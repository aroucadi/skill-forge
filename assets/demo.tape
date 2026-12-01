# assets/demo.tape — 18-second Before vs. After Proof
Output assets/demo.gif
Output assets/demo.mp4

Set Shell "bash"
Set FontSize 16
Set Width 1200
Set Height 680
Set Padding 24
Set Theme "Catppuccin Mocha"
Set TypingSpeed 45ms
Set Framerate 30

# Beat 1: Show the audit catching real defects (Before)
Type "# 1. Audit an unpolished skills repo before launch"
Enter
Sleep 600ms
Type "python3 scripts/audit_skill_repo.py . --format table"
Enter
Sleep 3500ms

# Beat 2: Generate ethical launch kit after fixing issues (After)
Type "# 2. Generate ethical launch campaign kit"
Enter
Sleep 600ms
Type "python3 scripts/audit_skill_repo.py . --generate-launch-kit"
Enter
Sleep 4000ms
