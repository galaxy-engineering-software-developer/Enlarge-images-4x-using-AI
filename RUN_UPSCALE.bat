@echo off
title AI Upscale - Real-ESRGAN local
cd /d %~dp0
set EXE=realesrgan-ncnn-vulkan.exe
if not exist "%EXE%" goto noexe
if "%~1"=="" goto menu
set MODEL=realesrgan-x4plus
if "%~2"=="anime" set MODEL=realesrgan-x4plus-anime
echo Upscaling %~1 with %MODEL% ...
"%EXE%" -i "%~1" -o "output\%~n1_x4.png" -n %MODEL% -f png
echo.
echo Done. See the output folder.
pause
exit /b 0
:noexe
echo ERROR: realesrgan-ncnn-vulkan.exe not found.
echo Extract the zip fully, then run this bat inside the extracted folder.
pause
exit /b 1
:menu
echo =====================================
echo  AI Upscale - Real-ESRGAN - local
echo =====================================
echo  Put images into the input folder first.
echo  Or drag and drop an image file onto this bat.
echo.
echo  1 = Photo / figure photo   x4  realesrgan-x4plus
echo  2 = Anime / illustration   x4  realesrgan-x4plus-anime
echo  3 = Fast, light model      x4  realesr-animevideov3
echo.
set /p CHOICE=Choose 1, 2 or 3 and press Enter [1]:
if "%CHOICE%"=="2" goto anime
if "%CHOICE%"=="3" goto fast
goto photo
:photo
set MODEL=realesrgan-x4plus
goto run
:anime
set MODEL=realesrgan-x4plus-anime
goto run
:fast
set MODEL=realesr-animevideov3
goto run
:run
echo.
echo Model: %MODEL%
echo Input folder: input   Output folder: output
"%EXE%" -i input -o output -n %MODEL% -f png
echo.
echo Done. Upscaled images are in the output folder.
pause
exit /b 0
