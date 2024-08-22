call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat"
set JAVA_HOME=C:\Users\knight\scoop\apps\openjdk8-redhat\current
rmdir /Q /S src
git clone --recurse-submodules https://github.com/PrismLauncher/PrismLauncher.git src
cd src
gh pr checkout 2069
git switch develop
git merge feature/java-downloader develop
git apply ..\patches\curseforge.patch
git apply ..\patches\ftb.patch
git apply ..\patches\no_drm.patch
cmake -Bbuild -DCMAKE_INSTALL_PREFIX=install -DENABLE_LTO=ON -DCMAKE_PREFIX_PATH=C:\Qt\6.6.2\msvc2019_64\lib\cmake
cmake --build build --config Release -- /p:UseMultiToolTask=true /p:EnforceProcessCountAcrossBuilds=true
cmake --install build --config Release
pause