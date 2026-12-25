@echo off
setlocal
cd /d "%~dp0"
where java >nul 2>nul
if errorlevel 1 (
  echo Java 17 / Android Studio required. Install Android Studio first.
  pause
  exit /b 1
)
if not exist gradlew.bat (
  echo Android Studio: Open this folder ^> Build ^> Build APK^(s^) to generate the APK.
  echo If using command line, install Gradle 8.9 and run: gradle assembleDebug
  pause
  exit /b 1
)
call gradlew.bat assembleDebug
if not errorlevel 1 echo APK saved under app\build\outputs\apk\debug\
pause
