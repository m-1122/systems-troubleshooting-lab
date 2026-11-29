# 001: Ubuntu VM SSH Access

## Local access: Windows PowerShell to Ubuntu via VirtualBox NAT

Status: Pending verification

OpenSSH Server was installed in the Ubuntu VM. Before the NAT forwarding
change, `ssh -p 2222 USER@127.0.0.1` returned `Connection refused`.

Forwarding rule to verify: TCP `127.0.0.1:2222` on the Windows host
to port `22` in the Ubuntu guest.

Retest from Windows with `ssh -p 2222 USER@127.0.0.1`, replacing `USER`
with the Ubuntu login. If login succeeds, run `hostname` and record
whether it identifies the expected VM. No successful retest is recorded.

## Remote access: second computer to Ubuntu via Tailscale

Status: Planned - not tested

Plan: connect the Ubuntu VM and a second computer to the same private
Tailscale network. From the second computer on a different network,
test SSH to the VM's Tailscale address on port 22 and verify the hostname.
The plan does not require a public IP for the VM or router port forwarding.
Tailscale has not been deployed or tested in this lab.
