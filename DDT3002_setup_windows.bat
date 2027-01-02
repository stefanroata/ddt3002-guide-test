@echo off
setlocal
title DDT3002 setup

echo ============================================================
echo  DDT3002 setup for Windows
echo  Installs what is missing: Visual Studio Code, Python 3.12,
echo  the Python and Jupyter extensions, and the Python packages
echo  for the course.
echo  Visual Studio Code, Python and the extensions are left as they are when already installed.
echo  Keep this window open until it says SETUP FINISHED.
echo ============================================================
echo.

rem ---------- winget, the Windows tool this setup uses to install programs ----------
where winget >nul 2>nul
if errorlevel 1 goto WINGET_INSTALL
echo winget already installed
goto WINGET_DONE
:WINGET_INSTALL
echo Installing winget, the Windows tool this setup uses to install programs ...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; $ProgressPreference='SilentlyContinue'; $a = if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') {'arm64'} else {'x64'}; $d = Join-Path $env:TEMP 'ddt3002_winget'; New-Item -ItemType Directory -Force $d | Out-Null; $u = 'https://github.com/microsoft/winget-cli/releases/latest/download'; Invoke-WebRequest \"$u/DesktopAppInstaller_Dependencies.zip\" -OutFile \"$d\deps.zip\"; Invoke-WebRequest \"$u/Microsoft.DesktopAppInstaller_8wekyb3d8bbwe.msixbundle\" -OutFile \"$d\winget.msixbundle\"; New-Item -ItemType Directory -Force \"$d\deps\" | Out-Null; tar -xf \"$d\deps.zip\" -C \"$d\deps\"; Get-ChildItem \"$d\deps\" -Recurse -Filter *.appx | Where-Object { $_.FullName -match $a } | ForEach-Object { try { Add-AppxPackage $_.FullName } catch {} }; Add-AppxPackage \"$d\winget.msixbundle\""
set "PATH=%LOCALAPPDATA%\Microsoft\WindowsApps;%PATH%"
where winget >nul 2>nul
if errorlevel 1 goto NO_WINGET
echo winget installed
:WINGET_DONE
echo.

rem ---------- Part 1. Visual Studio Code ----------
set "P1=COMPLETED"
call :FIND_CODE
if defined CODE goto CODE_PRESENT
where winget >nul 2>nul
if errorlevel 1 goto NO_WINGET
echo [1/5] Installing Visual Studio Code for this Windows user only (no administrator rights needed) ...
winget install -e --id Microsoft.VisualStudioCode --scope user --silent --accept-package-agreements --accept-source-agreements
call :FIND_CODE
if defined CODE goto CODE_DONE
echo       Trying the standard Visual Studio Code installation ...
winget install -e --id Microsoft.VisualStudioCode --silent --accept-package-agreements --accept-source-agreements
call :FIND_CODE
if not defined CODE goto NO_CODE
goto CODE_DONE
:CODE_PRESENT
set "P1=ALREADY INSTALLED"
echo [1/5] Visual Studio Code is already installed. Skipping.
:CODE_DONE
echo       Using: %CODE%
echo Part 1 - Download VSCode - %P1%
echo.

rem ---------- Part 2. Python 3.12 ----------
set "P2=COMPLETED"
rem On Windows laptops with ARM chips, the standard (x64) Python 3.12 is installed: every package for the course has a version for it
set "ARCH="
if /i "%PROCESSOR_ARCHITECTURE%"=="ARM64" set "ARCH=--architecture x64"
call :FIND_PYTHON
if defined PY goto PYTHON_PRESENT
where winget >nul 2>nul
if errorlevel 1 goto NO_WINGET
echo [2/5] Installing Python 3.12 for this Windows user only (no administrator rights needed) ...
winget install -e --id Python.Python.3.12 --scope user %ARCH% --silent --accept-package-agreements --accept-source-agreements
call :FIND_PYTHON
if defined PY goto PYTHON_DONE
echo       Trying the standard Python 3.12 installation ...
winget install -e --id Python.Python.3.12 %ARCH% --silent --accept-package-agreements --accept-source-agreements
call :FIND_PYTHON
if defined PY goto PYTHON_DONE
if not defined ARCH goto NO_PYTHON
echo       Downloading Python 3.12 from python.org ...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ProgressPreference='SilentlyContinue'; $f = Join-Path $env:TEMP 'ddt3002_python312.exe'; Invoke-WebRequest 'https://www.python.org/ftp/python/3.12.10/python-3.12.10-amd64.exe' -OutFile $f; Start-Process $f -ArgumentList '/quiet','InstallAllUsers=0','PrependPath=0' -Wait"
call :FIND_PYTHON
if not defined PY goto NO_PYTHON
goto PYTHON_DONE
:PYTHON_PRESENT
set "P2=ALREADY INSTALLED"
echo [2/5] Python 3.12 is already installed. Skipping.
:PYTHON_DONE
echo       Using: %PY%
echo Part 2 - Download Python 3.12 - %P2%
echo.

rem ---------- Part 3. Extensions (an extension that is already installed is left as it is) ----------
set "P3=ALREADY INSTALLED"
if not exist "%USERPROFILE%\.vscode\extensions\ms-python.python-*" set "P3=COMPLETED"
if not exist "%USERPROFILE%\.vscode\extensions\ms-toolsai.jupyter-*" set "P3=COMPLETED"
if "%P3%"=="ALREADY INSTALLED" goto EXT_PRESENT
echo [3/5] Installing the Python and Jupyter extensions in Visual Studio Code ...
call "%CODE%" --install-extension ms-python.python
if errorlevel 1 goto EXT_FAILED
call "%CODE%" --install-extension ms-toolsai.jupyter
if errorlevel 1 goto EXT_FAILED
goto EXT_DONE
:EXT_PRESENT
echo [3/5] The Python and Jupyter extensions are already installed. Skipping.
:EXT_DONE
echo Part 3 - Install the Python and Jupyter extensions - %P3%
echo.

rem ---------- Part 4. Python packages for the course, installed into this Windows user's own folder (left as they are when already installed) ----------
set "P4=ALREADY INSTALLED"
rem The exact versions installed
set "MAIN=ipykernel==7.4.0 numpy==2.5.5 pandas==3.1.2 matplotlib==3.11.2 scipy==1.18.1 scikit-learn==1.10.0 torch==2.15.0 transformers==5.27.1 jinja2==3.1.6 sentence-transformers==6.3.0 google-genai==3.12.0 python-dotenv==1.2.4"
"%PY%" -c "import importlib.metadata as m,sys; d={(x.metadata['Name'] or '').lower():x.version.split('+')[0] for x in m.distributions()}; sys.exit(0 if all(d.get(a.split('==')[0])==a.split('==')[1] for a in sys.argv[1:]) else 1)" %MAIN% || set "P4=COMPLETED"
if "%P4%"=="ALREADY INSTALLED" goto PKG_PRESENT
echo [4/5] Installing the Python packages for the course: ipykernel, numpy, pandas, matplotlib, seaborn,
echo       scipy, scikit-learn, statsmodels, nltk, gensim, requests, torch, transformers,
echo       jinja2, sentence-transformers, google-genai and python-dotenv ...
"%PY%" -m pip install --user --no-warn-script-location --disable-pip-version-check %MAIN%
if errorlevel 1 goto PIP_FAILED
rem The other packages used in the course, one at a time. One that has no version for this laptop is left out.
for %%P in ("seaborn==0.13.2" "nltk==3.10.4" "requests==2.34.2" "statsmodels==0.15.0" "gensim==4.4.0") do "%PY%" -m pip install --user --no-warn-script-location --disable-pip-version-check --only-binary=:all: %%P %MAIN% 2>nul
goto PKG_DONE
:PKG_PRESENT
echo [4/5] The Python packages for the course are already installed. Skipping.
:PKG_DONE
echo Part 4 - Install the Python packages for the course - %P4%
echo.

rem ---------- Part 5. Check ----------
echo [5/5] Checking the installation ...
"%PY%" -c "import sys, ipykernel, numpy, pandas, matplotlib, scipy, sklearn, torch, transformers, jinja2, sentence_transformers, google.genai, dotenv; print('Python', sys.version.split()[0]); [print(' ', m.__name__, m.__version__) for m in (ipykernel, numpy, pandas, matplotlib, scipy, sklearn, torch, transformers, jinja2, sentence_transformers)]"
if errorlevel 1 goto CHECK_FAILED
"%PY%" -c "import importlib.metadata as m; d={(x.metadata['Name'] or '').lower():x.version for x in m.distributions()}; [print(' ', n, d[n]) for n in ('google-genai','python-dotenv','seaborn','nltk','requests','statsmodels','gensim') if n in d]"
call "%CODE%" --list-extensions | findstr /i /x "ms-python.python ms-toolsai.jupyter"
echo Part 5 - Check the installation - COMPLETED
echo.
echo ============================================================
echo  SETUP FINISHED. You can close this window.
echo ============================================================
goto END

:NO_WINGET
echo ERROR: winget, the Windows tool this setup uses, could not be installed.
echo Open the Microsoft Store, install "App Installer", then run this file again.
goto END

:NO_PYTHON
echo ERROR: Python 3.12 was not found after the installation.
goto END

:NO_CODE
echo ERROR: Visual Studio Code was not found after the installation.
goto END

:EXT_FAILED
echo ERROR: A Visual Studio Code extension could not be installed.
echo Check your internet connection and run this file again.
goto END

:PIP_FAILED
echo ERROR: The Python packages could not be installed.
echo Check your internet connection and run this file again.
goto END

:CHECK_FAILED
echo ERROR: A Python package was installed but does not work.
goto END

:END
echo.
pause
endlocal
exit /b

rem ---------- Finds an existing Python 3.12 and puts its path in PY ----------
:FIND_PYTHON
set "PY="
rem A Python 3.12 that does not start (its python312.dll is missing, or running it gives an error) is not used
if exist "%LOCALAPPDATA%\Programs\Python\Python312\python.exe" if exist "%LOCALAPPDATA%\Programs\Python\Python312\python312.dll" set "PY=%LOCALAPPDATA%\Programs\Python\Python312\python.exe"
if defined PY "%PY%" -c "pass" >nul 2>nul || set "PY="
if defined PY exit /b 0
if exist "%ProgramFiles%\Python312\python.exe" if exist "%ProgramFiles%\Python312\python312.dll" set "PY=%ProgramFiles%\Python312\python.exe"
if defined PY "%PY%" -c "pass" >nul 2>nul || set "PY="
if defined PY exit /b 0
where py >nul 2>nul
if errorlevel 1 exit /b 0
for /f "delims=" %%i in ('py -3.12 -c "import sys; print(sys.executable)" 2^>nul') do set "PY=%%i"
rem A Python 3.12 built for ARM chips is not used
if defined PY "%PY%" -c "import sysconfig,sys; sys.exit(1 if sysconfig.get_platform()=='win-arm64' else 0)" || set "PY="
exit /b 0

rem ---------- Finds an existing Visual Studio Code and puts its command in CODE ----------
:FIND_CODE
set "CODE="
if exist "%LOCALAPPDATA%\Programs\Microsoft VS Code\bin\code.cmd" set "CODE=%LOCALAPPDATA%\Programs\Microsoft VS Code\bin\code.cmd"
if defined CODE exit /b 0
if exist "%ProgramFiles%\Microsoft VS Code\bin\code.cmd" set "CODE=%ProgramFiles%\Microsoft VS Code\bin\code.cmd"
if defined CODE exit /b 0
for /f "delims=" %%i in ('where code.cmd 2^>nul') do if not defined CODE set "CODE=%%i"
exit /b 0
