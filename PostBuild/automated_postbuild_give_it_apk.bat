
@echo off

rem Java JDK & android.jar filepaths
rem [i] Change these if needed (no need to add quotes)
set JAVA_HOME=C:\java\jdk-14.0.1
set ANDROID_JAR=C:\Android\platforms\android-37.0\android.jar

rem Proguard & R8 configs
set PROGUARD_CONFIG=.\proguard-7.9.1\proguard-android-app-optimize.pro
set MINIMUM_API_LEVEL=9
set R8_CONFIG=.\r8-9.1.31\r8-android-app-optimize.pro

rem Delayed expansion only enabled when needed
setlocal EnableDelayedExpansion

rem APK file path & filename
set APK_FILEPATH=%~f1
set APK_FILENAME=%~nx1
set APK_FILENAME_WITHOUT_EXT=!APK_FILENAME:~0,-4!

rem Dex2Jar output JAR filename
set DEX2JAR_OUTPUT_FILENAME=%APK_FILENAME_WITHOUT_EXT%-dex2jar.jar

rem ProGuard output JAR filename
set PROGUARD_OUTPUT_FILENAME=%APK_FILENAME_WITHOUT_EXT%-proguard.jar

rem R8 output DEX filename mask
rem This is actually a fixed filename mask
rem
rem It's not possible to customize it:
rem  - it will always be e.g. classes.dex, classes2.dex [...]
rem
set R8_OUTPUT_FILENAME_MASK=classes*.dex

rem Delayed expansion disabled when no longer needed
setlocal DisableDelayedExpansion

rem Path to the Android SDK build-tools folder
rem [i] Change it if needed (no need to add quotes)
set BUILD_TOOLS_FOLDERPATH=C:\Android\build-tools\37.0.0

rem Keystore used for signing APK file:
rem  - "pass:the password" -> directly providing the password
rem  - "env:variable_name" -> get the password from environment variable
rem
rem [i] Change these if needed (no need to add quotes)
set SIGNING_KEYSTORE_FILEPATH=..\Keystore\release-private\release.keystore
set SIGNING_KEYSTORE_PASSWORD=env:APU_KEYSTORE_PW
set SIGNING_KEY_NAME=gdmeunier
set SIGNING_KEY_PASSWORD=env:APU_KEY_PW

rem Initial empty echo line
echo.

rem Processing original APK file
rem ============================

:dex2jar

rem Prepare (to remove any prior Dex2Jar JAR file)
del /F /Q "%DEX2JAR_OUTPUT_FILENAME%" >NUL 2>NUL

rem Dex2Jar
call :logInfo "Running Dex2Jar on the provided APK file..."
echo.
set LIBS=.\dex-tools-v2.4\lib
"%JAVA_HOME%\bin\java.exe" -cp "%LIBS%\antlr-3.5.2.jar;%LIBS%\antlr-runtime-3.5.2.jar;%LIBS%\antlr4-4.9.3.jar;%LIBS%\antlr4-runtime-4.9.3.jar;%LIBS%\asm-9.5.jar;%LIBS%\asm-analysis-9.5.jar;%LIBS%\asm-commons-9.5.jar;%LIBS%\asm-tree-9.5.jar;%LIBS%\asm-util-9.5.jar;%LIBS%\d2j-base-cmd-v2.4.jar;%LIBS%\d2j-jasmin-v2.4.jar;%LIBS%\d2j-smali-v2.4.jar;%LIBS%\dex-ir-v2.4.jar;%LIBS%\dex-reader-api-v2.4.jar;%LIBS%\dex-reader-v2.4.jar;%LIBS%\dex-tools-v2.4.jar;%LIBS%\dex-translator-v2.4.jar;%LIBS%\dex-writer-v2.4.jar;%LIBS%\dx-30.0.2.jar;%LIBS%\icu4j-69.1.jar;%LIBS%\javax.json-1.0.4.jar;%LIBS%\org.abego.treelayout.core-1.0.3.jar;%LIBS%\ST4-4.3.1.jar" com.googlecode.dex2jar.tools.Dex2jarCmd -f "%APK_FILEPATH%" -o ".\%DEX2JAR_OUTPUT_FILENAME%"

call :logDone "Dex2Jar done."
echo.

:proguard

rem Prepare (to remove any prior ProGuarded JAR file)
del /F /Q "%PROGUARD_OUTPUT_FILENAME%" >NUL 2>NUL

rem ProGuard
call :logInfo "Running ProGuard on the located JAR file..."
echo.
"%JAVA_HOME%\bin\java.exe" -jar ".\proguard-7.9.1\lib\proguard.jar" -include "%PROGUARD_CONFIG%" -libraryjars "%ANDROID_JAR%" -injars "%DEX2JAR_OUTPUT_FILENAME%" -outjars "%PROGUARD_OUTPUT_FILENAME%"

call :logDone "ProGuard done."
echo.

rem Cleanup
del /F /Q "%DEX2JAR_OUTPUT_FILENAME%"

:r8

rem Prepare (to remove any prior classes*.dex files)
del /F /Q "%R8_OUTPUT_FILENAME_MASK%" >NUL 2>NUL

rem R8
call :logInfo "Running R8 on the ProGuard output JAR file..."
echo.
"%JAVA_HOME%\bin\java.exe" -cp ".\r8-9.1.31\r8-9.1.31.jar" com.android.tools.r8.R8 --release --min-api %MINIMUM_API_LEVEL% --output "." --pg-conf "%R8_CONFIG%" --lib "%ANDROID_JAR%" "%PROGUARD_OUTPUT_FILENAME%"

call :logDone "R8 done."
echo.

rem Cleanup
del /F /Q "%PROGUARD_OUTPUT_FILENAME%"

rem Extract APK file (without META-INF folder & DEX files)
rem ======================================================

:extractAPK

rem Prepare (to remove any prior APK extraction folder)
rmdir /S /Q ".\%APK_FILENAME_WITHOUT_EXT%" >NUL 2>NUL

call :logInfo "Extracting original APK..."
echo.
".\7zip-26.06\7za.exe" x "%APK_FILEPATH%" "-o%CD%\%APK_FILENAME_WITHOUT_EXT%" "-x!META-INF\*" "-x!*.dex"

call :logDone "Extracting original APK done."
echo.

rem
rem (No deleting of the original APK file)
rem

rem Replace DEX file with R8 version
rem ================================

:replaceDEX

call :logInfo "Replace original DEX file..."
echo.
copy /Y /B "%R8_OUTPUT_FILENAME_MASK%" ".\%APK_FILENAME_WITHOUT_EXT%"

call :logDone "Replace original DEX file done."
echo.

rem Cleanup
del /F /Q "%R8_OUTPUT_FILENAME_MASK%"

rem Create unsigned APK file
rem ========================

:createAPK

rem Prepare (to remove any prior 7-Zip APK file)
del /F /Q ".\%APK_FILENAME_WITHOUT_EXT%-7zip.apk" >NUL 2>NUL

call :logInfo "Creating APK file..."
echo.

rem Don't include already-compressed file formats & resources.arsc
rem because we will compress here with high compression method
rem
rem -mm=Deflate :: Deflate compression method
rem -mx=9       :: Ultra compression level (9)
rem -mt=on      :: Use multi-threading
rem -mcl=off    :: Don't use local system codepage for filenames
rem -mcu=on     :: Use UTF-8 codepage for filenames with non-ASCII symbols
rem -mtm=off    :: Modified timestamp include (1980 for ZIP)
rem -mtc=off    :: Created  timestamp include (off)
rem -mta=off    :: Accessed timestamp include (off)
rem -mtp=2      :: Timestamp precision (2 = DOS)
rem -sdel       :: Delete archived files after archiving
rem
rem Must not be compressed according to AAPT2.exe:
rem  - *.jpg,
rem  - *.mp3,
rem  - *.mp4,
rem  - *.png,
rem  - *.wav,
rem  - *.webp,
rem  - resources.arsc
rem
rem -xr!*.ext   :: Exclude file matching mask (recursive)
rem -x!file.ext :: Exclude file matching mask (non-recursive)
rem
".\7zip-26.06\7za.exe" a ".\%APK_FILENAME_WITHOUT_EXT%-7zip.apk" ".\%APK_FILENAME_WITHOUT_EXT%\*" "-xr!*.jpg" "-xr!*.mp3" "-xr!*.mp4" "-xr!*.png" "-xr!*.wav" "-xr!*.webp" "-x!resources.arsc" -tzip -mm=Deflate -mx=9 -mmt=on -mcl=off -mcu=on -mtm=off -mtc=off -mta=off -mtp=2 -sdel

rem Now add resources.arsc & remaining uncompressed
rem
rem -mm=Copy :: Copy compression method
rem -mx=0    :: Store compression level (0)
rem -mt=on   :: Use multi-threading
rem -mcl=off :: Don't use local system codepage for filenames
rem -mcu=on  :: Use UTF-8 codepage for filenames with non-ASCII symbols
rem -mtm=off :: Modified timestamp include (1980 for ZIP)
rem -mtc=off :: Created  timestamp include (off)
rem -mta=off :: Accessed timestamp include (off)
rem -mtp=2   :: Timestamp precision (2 = DOS)
rem
".\7zip-26.06\7za.exe" a ".\%APK_FILENAME_WITHOUT_EXT%-7zip.apk" ".\%APK_FILENAME_WITHOUT_EXT%\*" -tzip -mm=Copy -mx=0 -mmt=on -mcl=off -mcu=on -mtm=off -mtc=off -mta=off -mtp=2

call :logDone "Creating APK file done."
echo.

rem Cleanup
rmdir /S /Q ".\%APK_FILENAME_WITHOUT_EXT%"

rem zipalign APK file
rem =================

:zipalignAPK

rem Prepare (to remove any prior zipaligned 7-Zip APK file)
del /F /Q ".\%APK_FILENAME_WITHOUT_EXT%-7zip-zipaligned.apk" >NUL 2>NUL

call :logInfo "zipaligning APK file..."
echo.
"%BUILD_TOOLS_FOLDERPATH%\zipalign.exe" -f -P 16 -v 4 ".\%APK_FILENAME_WITHOUT_EXT%-7zip.apk" ".\%APK_FILENAME_WITHOUT_EXT%-7zip-zipaligned.apk"

call :logDone "zipaligning APK file done."
echo.

rem Cleanup
del /F /Q ".\%APK_FILENAME_WITHOUT_EXT%-7zip.apk"

rem Sign zipaligned APK file
rem ========================

:signAPK

rem Prepare (to remove any prior completed APK file)
del /F /Q ".\%APK_FILENAME_WITHOUT_EXT%-7zip-zipaligned-signed.apk" >NUL 2>NUL

call :logInfo "Signing APK file..."
echo.
"%JAVA_HOME%\bin\java.exe" -jar "%BUILD_TOOLS_FOLDERPATH%\lib\apksigner.jar" sign --ks "%SIGNING_KEYSTORE_FILEPATH%" --ks-pass "%SIGNING_KEYSTORE_PASSWORD%" --ks-key-alias "%SIGNING_KEY_NAME%" --key-pass "%SIGNING_KEY_PASSWORD%" --v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled false --v4-signing-enabled false --out ".\%APK_FILENAME_WITHOUT_EXT%-7zip-zipaligned-signed.apk" ".\%APK_FILENAME_WITHOUT_EXT%-7zip-zipaligned.apk"

call :logDone "Signing APK file done."
echo.

rem Cleanup
del /F /Q ".\%APK_FILENAME_WITHOUT_EXT%-7zip-zipaligned.apk"

rem Final
rem =====

:end

call :logEnd "Press any key to exit..."
echo.
@pause >NUL

exit

rem Small text highlight helper
rem ===========================

rem "exit /B 0" means you exit the procedure of batch file with errorcode zero
rem https://raacker.github.io/scripting/print-color-in-terminal/

:logInfo

".\coloredtext-1.0\clt.exe" "%~1" --colors=White,Blue
exit /B 0

:logDone

".\coloredtext-1.0\clt.exe" "%~1" --colors=White,DarkGreen
exit /B 0

:logEnd

".\coloredtext-1.0\clt.exe" "%~1" --colors=White,DarkMagenta
exit /B 0


