@echo off
setlocal
cd /d "%~dp0"

echo ==============================================
echo          Build Planner 2027 Android APK
echo ==============================================

if defined ANDROID_SDK_ROOT (
  set "SDK=%ANDROID_SDK_ROOT%"
) else if defined ANDROID_HOME (
  set "SDK=%ANDROID_HOME%"
) else (
  set "SDK=%LOCALAPPDATA%\Android\Sdk"
)

if not exist "%SDK%\platforms\android-35\android.jar" (
  echo [ERROR] Android SDK Platform 35 is not installed.
  echo Open this project in Android Studio, then install:
  echo   - Android SDK Platform 35
  echo   - Android SDK Build-Tools 35.0.0 or newer
  echo Then run this file again.
  pause
  exit /b 1
)

where gradle >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Gradle was not found in PATH.
  echo Recommended: open this folder in Android Studio and choose:
  echo   Build ^> Build Bundle(s) / APK(s) ^> Build APK(s)
  echo Android Studio will sync Gradle and create the APK.
  echo Expected output:
  echo   app\build\outputs\apk\debug\app-debug.apk
  pause
  exit /b 1
)

set "ANDROID_SDK_ROOT=%SDK%"
set "ANDROID_HOME=%SDK%"
gradle --no-daemon assembleDebug
if errorlevel 1 (
  echo [ERROR] Build failed. Check Android Studio / Gradle sync messages.
  pause
  exit /b 1
)

if exist "app\build\outputs\apk\debug\app-debug.apk" (
  echo.
  echo [SUCCESS] APK created:
  echo %CD%\app\build\outputs\apk\debug\app-debug.apk
) else (
  echo [ERROR] Gradle completed but APK was not found.
)
pause
