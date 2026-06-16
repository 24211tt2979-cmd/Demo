@echo off
chcp 65001 > nul
title Push Project to GitHub - dulieuBE1
color 0A

echo ===================================================
echo           PUSH PROJECT TO GITHUB SCRIPT
echo ===================================================
echo.

:: Check if git is installed
where git >nul 2>nul
if %errorlevel% neq 0 (
    color 0C
    echo [ERROR] Git is not installed or not in system PATH.
    echo Please install Git from https://git-scm.com/ and try again.
    pause
    exit /b
)

:: Check if .git directory exists
if not exist ".git" (
    echo [INFO] Git repository not initialized. Initializing now...
    git init
    if %errorlevel% neq 0 (
        color 0C
        echo [ERROR] Failed to initialize Git repository.
        pause
        exit /b
    )
)

:: Add all files
echo [INFO] Adding files to staging area...
git add .
if %errorlevel% neq 0 (
    color 0C
    echo [ERROR] Failed to add files.
    pause
    exit /b
)

:: Get commit message
echo.
set /p commit_msg="Enter commit message [Default: Initial commit]: "
if "%commit_msg%"=="" set commit_msg=Initial commit

:: Commit
echo.
echo [INFO] Committing changes...
git commit -m "%commit_msg%"

:: Set main branch
echo [INFO] Setting main branch to 'main'...
git branch -M main

:: Configure remote origin
echo [INFO] Configuring remote origin to https://github.com/24211tt2979-cmd/Demo.git ...
git remote remove origin >nul 2>nul
git remote add origin https://github.com/24211tt2979-cmd/Demo.git
if %errorlevel% neq 0 (
    color 0C
    echo [ERROR] Failed to configure remote origin.
    pause
    exit /b
)

:: Push changes
echo.
echo [INFO] Pushing code to GitHub (main branch)...
echo (If prompted, please authenticate in your browser or enter your credentials)
echo.
git push -u origin main

if %errorlevel% equ 0 (
    echo.
    echo ===================================================
    echo [SUCCESS] Code successfully pushed to GitHub!
    echo URL: https://github.com/24211tt2979-cmd/Demo
    echo ===================================================
) else (
    color 0C
    echo.
    echo ===================================================
    echo [ERROR] Failed to push code to GitHub.
    echo Please make sure:
    echo 1. You have write access to this repository.
    echo 2. You are authenticated with your GitHub account.
    echo 3. The remote repository is empty or doesn't have conflicting history.
    echo    (Use git pull before pushing if needed)
    echo ===================================================
)

echo.
pause
