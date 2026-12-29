@echo off
setlocal
REM OxygenTV Windows x64 一键构建（需已装 Flutter 3.38.9 + Visual Studio 2022 C++ 桌面开发 + Node 22 + Python 3）
cd /d %~dp0flutter
python prepare_platform.py || exit /b 1
call flutter config --enable-windows-desktop
call flutter create --platforms=windows --project-name=marco_movie .
python prepare_platform.py || exit /b 1
call flutter pub get || exit /b 1
cmake -S packages\quickjs_engine\native -B packages\quickjs_engine\native\build -A x64 || exit /b 1
cmake --build packages\quickjs_engine\native\build --config Release --parallel 4 || exit /b 1
call flutter build windows --release --build-name=1.0.18 --build-number=149 || exit /b 1
set REL=build\windows\x64\runner\Release
python ..\scripts\prepare_catpaw_runtime.py --platform windows --destination "%REL%\data\node" || exit /b 1
python ..\scripts\prepare_windows_python_runtime.py --destination "%REL%\data\python" --verify || exit /b 1
if exist "%REL%\marco_movie.exe" ren "%REL%\marco_movie.exe" OxygenTV.exe
if not exist dist mkdir dist
powershell -NoProfile -Command "Compress-Archive -Path '%REL%\*' -DestinationPath 'dist\OxygenTV-1.0.18-windows-x64.zip' -Force"
echo Done: flutter\dist\OxygenTV-1.0.18-windows-x64.zip
pause
