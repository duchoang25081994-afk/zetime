@echo off
setlocal
cd /d "%~dp0"
echo ==========================================
echo ZeTime OpenAguja Android - Debug APK build
echo ==========================================
echo.
if exist "gradlew.bat" (
  set "GRADLE_CMD=gradlew.bat"
) else (
  where gradle >nul 2>nul
  if errorlevel 1 (
    echo ERROR: Gradle is not installed and this package has no Gradle Wrapper.
    echo.
    echo Easiest option:
    echo 1. Open this folder in Android Studio.
    echo 2. Install Android SDK Platform 35 when prompted.
    echo 3. Wait for Gradle sync, then choose Build ^> Build Bundle(s) / APK(s) ^> Build APK(s).
    echo.
    echo Command-line option: install Gradle 8.9, then run this file again.
    pause
    exit /b 1
  )
  set "GRADLE_CMD=gradle"
)
if "%ANDROID_HOME%"=="" if "%ANDROID_SDK_ROOT%"=="" echo WARNING: Android SDK environment variable is not set.
call %GRADLE_CMD% testDebugUnitTest
if errorlevel 1 goto :fail
call %GRADLE_CMD% assembleDebug
if errorlevel 1 goto :fail
echo.
echo BUILD SUCCESS. APK: %CD%\app\build\outputs\apk\debug\app-debug.apk
if exist "app\build\outputs\apk\debug\app-debug.apk" explorer.exe "app\build\outputs\apk\debug"
pause
exit /b 0
:fail
echo BUILD FAILED. Copy the full error above for diagnosis.
pause
exit /b 1
