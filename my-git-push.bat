@echo off
git add .
git diff --cached --quiet
if %errorlevel% equ 0 (
    echo no new commit, skip commit and push
) else (
    git commit -m "my-web-nav"
    git push
    echo "success"
)
rem pause
