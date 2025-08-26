@echo off
echo.
echo BEFORE PROCEEDING: If you haven't installed Qt already, do so through aqt using the following command: aqt install-qt windows desktop 6.6.2 win64_msvc2019_64 -O C:\Qt -m all
echo Also dotnet-script: dotnet tool install -g dotnet-script
echo.
pause >nul
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat"
set JAVA_HOME=C:\Users\knight\scoop\apps\openjdk8-redhat\current
rmdir /Q /S src
git clone --recurse-submodules https://github.com/PrismLauncher/PrismLauncher.git src
cd src
REM gh pr checkout 2069
REM git switch develop
REM git merge feature/java-downloader develop
dotnet-script ../build/applyPatches.csx
cmake -Bbuild -DCMAKE_INSTALL_PREFIX=install -DENABLE_LTO=ON -DCMAKE_PREFIX_PATH=C:\Qt\6.6.2\msvc2019_64\lib\cmake -DCMAKE_TOOLCHAIN_FILE=%userprofile%/scoop/apps/vcpkg/current/scripts/buildsystems/vcpkg.cmake
cmake --build build --config Release -- /p:UseMultiToolTask=true /p:EnforceProcessCountAcrossBuilds=true
cmake --install build --config Release

pause



