REM sets up temporary virtual environment for deployment and installs requirements.

pushd "c:\Instrument\var\tmp"
set UV_TEMP_VENV=C:\Instrument\Var\tmp\.deployscriptvenv
set UV_PYTHON=3.13
uv venv "%UV_TEMP_VENV%" --clear
if not "%errorlevel%" == "0" (
    @echo ERROR: failed to create deploy venv - is uv installed? see above
    popd
    exit /b 1
)
call "%UV_TEMP_VENV%\scripts\activate"
uv pip install -r "%~dp0\requirements.txt" --no-build
if errorlevel 1 (
    @echo ERROR: failed to install deploy script requirements
    popd
    exit /b 1
)
popd
