@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo [1/4] Git 설치 중...
start /wait "" "Git-2.56.1.2-64-bit.exe" /VERYSILENT /NORESTART

echo [2/4] VS Code 설치 중...
start /wait "" "VSCodeUserSetup-x64-1.150.0.exe" /VERYSILENT /MERGETASKS=!runcode,addcontextmenufiles,addcontextmenufolders,associatewithfiles,addtopath

echo [3/4] Anaconda 설치 중... (시간이 다소 소요됩니다)
start /wait "" "Anaconda3-2026.07-1-Windows-x86_64.exe" /InstallationType=JustMe /RegisterPython=0 /S /D=%UserProfile%\anaconda3

echo [4/4] Jupyter 커널(base, testAI) 및 가상환경 설정 중...
set "CONDA_ROOT=%USERPROFILE%\anaconda3"
if not exist "%CONDA_ROOT%\Scripts\activate.bat" set "CONDA_ROOT=C:\ProgramData\anaconda3"

call "%CONDA_ROOT%\Scripts\activate.bat" "%CONDA_ROOT%"

:: 1) base 환경 커널 등록
call "%CONDA_ROOT%\Scripts\conda.exe" run -n base python -m ipykernel install --user --name base --display-name base

:: 2) testAI 가상환경 생성 및 커널 등록 (conda-forge 채널 사용 및 conda run으로 직접 제어)
call "%CONDA_ROOT%\Scripts\conda.exe" create -y -n testAI -c conda-forge python=3.12 pip
call "%CONDA_ROOT%\Scripts\conda.exe" run -n testAI pip install jupyter notebook ipykernel
call "%CONDA_ROOT%\Scripts\conda.exe" run -n testAI python -m ipykernel install --user --name testAI --display-name testAI

echo 모든 설치와 환경 구성이 완료되었습니다!
pause

