# 002 — Ubuntu file read denied
Status: Resolved — verified

- Symptom: `cat raport.txt` returned `Permission denied`.
- Cause: `ls -l` showed `--w-------`: the owner had write permission but no read permission.
- Fix: Ran `chmod u+r raport.txt`. The permissions changed to `-rw-------`.
- Evidence:
  - Before fix: `cat raport.txt` returned `Permission denied` (`ls -l` showed `--w-------`).
  - After fix: `chmod u+r raport.txt` updated permissions to `-rw-------`, and running `cat raport.txt` printed `Raport testowy`.
