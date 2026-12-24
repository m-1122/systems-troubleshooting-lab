#requires -Version 5.1
#requires -Modules @{ ModuleName = 'Pester'; ModuleVersion = '6.0.0' }

BeforeAll {
    $script:EndpointTriageScriptPath = Join-Path $PSScriptRoot '..\Get-EndpointTriage.ps1'

    if (-not (Test-Path -LiteralPath $script:EndpointTriageScriptPath -PathType Leaf)) {
        throw "The endpoint triage script was not found at: $script:EndpointTriageScriptPath"
    }
}

Describe 'Get-EndpointTriage.ps1' {
    BeforeEach {
        Mock Get-CimInstance {
            switch ($ClassName) {
                'Win32_OperatingSystem' {
                    [pscustomobject]@{
                        Caption        = 'Microsoft Windows 11 Pro'
                        Version        = '10.0.26100'
                        BuildNumber    = '26100'
                        LastBootUpTime = (Get-Date).AddHours(-4)
                        OSArchitecture = '64-bit'
                    }
                }

                'Win32_LogicalDisk' {
                    [pscustomobject]@{
                        DeviceID  = 'C:'
                        FileSystem = 'NTFS'
                        Size      = [int64](100GB)
                        FreeSpace = [int64]0
                    }
                }

                'Win32_Service' {
                    $match = [regex]::Match($Filter, "Name='([^']+)'")
                    $serviceName = $match.Groups[1].Value
                    [pscustomobject]@{
                        Name      = $serviceName
                        State     = 'Running'
                        StartMode = 'Auto'
                    }
                }
            }
        }
    }

    It 'returns a structured report and keeps network collection disabled by default' {
        $report = & $script:EndpointTriageScriptPath

        $report.ScriptVersion | Should -Be '1.1.0'
        $report.ReadOnly | Should -BeTrue
        $report.NetworkConfiguration.Status | Should -Be 'SKIPPED'
        $report.OperatingSystem.Status | Should -Be 'OK'
        $report.LocalDisks.Status | Should -Be 'OK'
        $report.SelectedServices.Status | Should -Be 'OK'
    }

    It 'preserves zero free space and raises a critical disk finding' {
        $report = & $script:EndpointTriageScriptPath

        $report.LocalDisks.Data.FreeGB | Should -Be 0
        $report.LocalDisks.Data.FreePercent | Should -Be 0
        $report.Summary.OverallStatus | Should -Be 'CRITICAL'
        @($report.Findings | Where-Object { $_.Code -eq 'LOW_DISK_SPACE' -and $_.Severity -eq 'CRITICAL' }).Count | Should -Be 1
    }

    It 'raises a warning when free space reaches the configured warning threshold' {
        Mock Get-CimInstance {
            [pscustomobject]@{
                DeviceID   = 'C:'
                FileSystem = 'NTFS'
                Size       = [int64](100GB)
                FreeSpace  = [int64](15GB)
            }
        } -ParameterFilter { $ClassName -eq 'Win32_LogicalDisk' }

        $report = & $script:EndpointTriageScriptPath

        $report.LocalDisks.Data.FreePercent | Should -Be 15
        $report.Summary.OverallStatus | Should -Be 'WARNING'
        @($report.Findings | Where-Object { $_.Code -eq 'LOW_DISK_SPACE' -and $_.Severity -eq 'WARNING' }).Count | Should -Be 1
    }

    It 'reports an OS collection failure instead of returning an OK result with missing data' {
        Mock Get-CimInstance { } -ParameterFilter { $ClassName -eq 'Win32_OperatingSystem' }

        $report = & $script:EndpointTriageScriptPath

        $report.OperatingSystem.Status | Should -Be 'ERROR'
        $report.Summary.OverallStatus | Should -Be 'ERROR'
        @($report.Findings | Where-Object { $_.Area -eq 'OperatingSystem' -and $_.Severity -eq 'ERROR' }).Count | Should -Be 1
    }

    It 'rejects thresholds where critical is not lower than warning' {
        {
            & $script:EndpointTriageScriptPath -DiskWarningThresholdPercent 5 -DiskCriticalThresholdPercent 5
        } | Should -Throw '*must be lower*'
    }

    It 'writes valid JSON to a new path and refuses to overwrite an existing report' {
        $jsonPath = Join-Path $TestDrive 'endpoint-triage.json'

        $report = & $script:EndpointTriageScriptPath -JsonPath $jsonPath

        Test-Path -LiteralPath $jsonPath | Should -BeTrue
        $jsonReport = Get-Content -LiteralPath $jsonPath -Raw | ConvertFrom-Json
        $jsonReport.ScriptVersion | Should -Be '1.1.0'
        $jsonReport.JsonExportPath | Should -Be $jsonPath
        $report.JsonExportPath | Should -Be $jsonPath

        {
            & $script:EndpointTriageScriptPath -JsonPath $jsonPath
        } | Should -Throw '*refusing to overwrite*'
    }
}
