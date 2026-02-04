@echo off
setlocal enabledelayedexpansion
color 0A
echo ============================================
echo Metadata Copy Script
echo ============================================
echo.
echo This script copies metadata (timestamps, EXIF data, camera settings,
echo and other embedded information) from files in the current directory
echo to corresponding files with the same names in the "converted" subdirectory.
echo.
echo Metadata transferred includes:
echo - Creation dates
echo - Modification dates
echo - Media creation dates
echo - Camera settings (EXIF data)
echo - All other embedded tags
echo.
echo The destination files' metadata will be overwritten.
echo ============================================
echo.

REM Check if ExifTool is available
where exiftool >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: ExifTool is not installed or not in PATH.
    echo.
    echo Please download ExifTool from: https://exiftool.org/
    echo Extract exiftool.exe to this folder or add it to your system PATH.
    echo.
    pause
    exit /b 1
)

REM Create converted directory if it doesn't exist
if not exist "converted" (
    echo Creating "converted" directory...
    mkdir "converted"
    echo.
)

REM Check if converted directory exists and has files
if not exist "converted\*" (
    echo WARNING: The "converted" directory is empty.
    echo No files to update.
    echo.
    timeout /t 15 /nobreak
    exit /b 0
)

echo Starting metadata transfer...
echo.

set /a count=0
set /a success=0
set /a skipped=0

REM Loop through all files in current directory (excluding directories and the batch script itself)
for %%F in (*) do (
    if not "%%~nxF"=="%~nx0" (
        if exist "converted\%%~nxF" (
            set /a count+=1
            echo [!count!] Processing: %%~nxF
            
            REM Use ExifTool to copy all metadata tags from source to destination
            exiftool -tagsfromfile "%%F" -all:all -overwrite_original "converted\%%~nxF" >nul 2>&1
            
            if !errorlevel! equ 0 (
                set /a success+=1
                echo     Status: Metadata copied successfully
            ) else (
                echo     Status: Failed to copy metadata
            )
            echo.
        )
    )
)

echo ============================================
echo Metadata Transfer Complete
echo ============================================
echo Total files processed: %success%
echo.

REM Wait 10 seconds before exit
echo Closing in 10 seconds...
timeout /t 10 /nobreak >nul

endlocal
exit /b 0