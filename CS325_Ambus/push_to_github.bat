@echo off
REM Push the current folder to the GitHub repository provided by the user.
REM Run this from cmd.exe in the project folder: push_to_github.bat

SET REPO_URL=https://github.com/ambusjustin077/gravity-bounce-ambus.git

echo Ensuring we're in a git repository...
git rev-parse --is-inside-work-tree >nul 2>&1
IF ERRORLEVEL 1 (
  echo Initializing git repository...
  git init
) ELSE (
  echo Already a git repository.
)

echo Adding files...
git add .

echo Committing...
git commit -m "Initial import: Gravity Bounce (CS325)" 2>nul
IF ERRORLEVEL 1 (
  echo No new changes to commit or commit failed; continuing...
) ELSE (
  echo Commit created.
)

echo Setting main branch name...
git branch -M main 2>nul

echo Configuring remote 'origin'...
git remote get-url origin >nul 2>&1
IF ERRORLEVEL 0 (
  echo Remote 'origin' exists — updating URL to %REPO_URL%...
  git remote set-url origin %REPO_URL%
) ELSE (
  echo Adding remote 'origin' -> %REPO_URL%...
  git remote add origin %REPO_URL%
)

echo Pushing to origin main (you may be prompted to authenticate)...
git push -u origin main

echo Done. If the push failed, please copy and paste the error shown above and I can help troubleshoot.
