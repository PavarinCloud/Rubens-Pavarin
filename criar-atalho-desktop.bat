@echo off
REM Copia o atalho .url para a area de trabalho do usuario atual
set "ORIGEM=%~dp0Rubens-Pavarin.url"
set "DESTINO=%USERPROFILE%\Desktop\Rubens-Pavarin.url"

if not exist "%ORIGEM%" (
    echo Arquivo de atalho nao encontrado: %ORIGEM%
    exit /b 1
)

copy /Y "%ORIGEM%" "%DESTINO%" >nul
if %ERRORLEVEL%==0 (
    echo Atalho criado em: %DESTINO%
) else (
    echo Falha ao criar o atalho.
    exit /b 1
)
