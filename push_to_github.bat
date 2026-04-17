@echo off
echo.
echo ========================================
echo   Pushing Meal Trace Hub to GitHub
echo ========================================
echo.

cd /d "c:\Users\Tanvir\Downloads\project\meal-trace-hub-main"

:: Check if origin already exists
git remote get-url origin >nul 2>&1
if %errorlevel% neq 0 (
    echo Adding remote origin...
    git remote add origin https://github.com/tanvirtamboliai-glitch/FoodWasteManagementUsingQRScanner.git
) else (
    echo Remote origin already exists. Updating URL...
    git remote set-url origin https://github.com/tanvirtamboliai-glitch/FoodWasteManagementUsingQRScanner.git
)

echo.
echo Staging files...
git add .

echo.
echo Committing changes...
git commit -m "Complete project setup with attendance tracking, student name support, and IST timezone"

echo.
echo Pushing to GitHub (master branch)...
git push -u origin master

if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Push failed. Please check your internet connection and GitHub permissions.
) else (
    echo.
    echo [SUCCESS] Project pushed to GitHub successfully!
)

echo.
pause