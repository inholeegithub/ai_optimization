@echo off
chcp 65001 >nul
cd /d "%~dp0"

if "%~1"=="LOGGING" goto RUN_INSTALL

:: ====================================================
:: 1단계: 사용자 입력 및 로그 파일 래핑 실행
:: ====================================================
echo ====================================================
echo [Git 초기 사용자 정보 입력]
echo ====================================================
for /f "delims=" %%i in ('powershell -NoProfile -Command "[Console]::OutputEncoding = [System.Text.Encoding]::UTF8; Read-Host 'Git 사용자 이름(user.name)을 입력하세요 (예: 홍길동 또는 Hong Gil Dong)'"') do set "GIT_USER_NAME=%%i"
for /f "delims=" %%i in ('powershell -NoProfile -Command "[Console]::OutputEncoding = [System.Text.Encoding]::UTF8; Read-Host 'Git 이메일(user.email)을 입력하세요 (예: hong@example.com)'"') do set "GIT_USER_EMAIL=%%i"
echo ====================================================
echo.

:: 괄호 블록 밖이므로 %TEMP_PS1% 변수가 즉시 정상 인식됨
set "TEMP_PS1=%TEMP%\run_install_%RANDOM%.ps1"
(
    echo $ErrorActionPreference = 'Continue'
    echo $log = '%~dp0install_' + ^(Get-Date -Format 'yyyyMMdd_HHmmss'^) + '.log'
    echo ^& '%~f0' LOGGING 2^>^&1 ^| ForEach-Object { $_.ToString^(^) } ^| Tee-Object -FilePath $log
    echo Write-Host "`n[안내] 전체 설치 로그가 다음 파일에 저장되었습니다: $log"
) > "%TEMP_PS1%"

powershell -NoProfile -ExecutionPolicy Bypass -File "%TEMP_PS1%"
del /q "%TEMP_PS1%" >nul 2>&1
pause
exit /b

:: ====================================================
:: 2단계: 실제 설치 스크립트 시작
:: ====================================================
:RUN_INSTALL

:: 시작 시간 기록
for /f %%i in ('powershell -NoProfile -Command "[int](Get-Date -UFormat %%s)"') do set START_TIME=%%i
echo 설치 시작 시간: %TIME%
echo ====================================================

echo [1/5] Git 설치 및 초기 사용자 정보 설정 중...
start /wait Git-2.56.1.2-64-bit.exe /VERYSILENT /NORESTART

set "GIT_EXE=%ProgramFiles%\Git\cmd\git.exe"
if exist "%GIT_EXE%" (
    if not "%GIT_USER_NAME%"=="" "%GIT_EXE%" config --global user.name "%GIT_USER_NAME%"
    if not "%GIT_USER_EMAIL%"=="" "%GIT_EXE%" config --global user.email "%GIT_USER_EMAIL%"
    "%GIT_EXE%" config --global init.defaultBranch main
    "%GIT_EXE%" config --global core.autocrlf true
) else (
    echo [WARN] Git 실행 파일을 찾지 못해 초기 설정을 건너뜁니다.
)

echo [2/5] VS Code 설치 중...
start /wait VSCodeUserSetup-x64-1.150.0.exe /VERYSILENT /MERGETASKS=!runcode,addcontextmenufiles,addcontextmenufolders,associatewithfiles,addtopath

echo [3/5] VS Code 확장 프로그램(Python, Jupyter) 설치 중...
set "VSCODE_CLI=%LocalAppData%\Programs\Microsoft VS Code\bin\code.cmd"
if exist "%VSCODE_CLI%" (
    call "%VSCODE_CLI%" --install-extension ms-python.python --force
    call "%VSCODE_CLI%" --install-extension ms-toolsai.jupyter --force
) else (
    echo [WARN] VS Code CLI를 찾을 수 없어 확장 프로그램 설치를 건너뜁니다.
)

echo [4/5] Anaconda 설치 중... (시간이 다소 소요됩니다)
start /wait Anaconda3-2026.07-1-Windows-x86_64.exe /InstallationType=JustMe /RegisterPython=0 /S /D=%UserProfile%\anaconda3

echo [5/5] Jupyter 커널(base, testAI), 가상환경 및 데이터 분석/AI 라이브러리 설치 중...
set "CONDA_ROOT=%USERPROFILE%\anaconda3"
if not exist "%CONDA_ROOT%\Scripts\conda.exe" set "CONDA_ROOT=C:\ProgramData\anaconda3"

:: Anaconda 백그라운드 설치 완료 대기 (최대 30초 추가 대기)
set /a WAIT_COUNT=0
:WAIT_CONDA
if not exist "%CONDA_ROOT%\Scripts\conda.exe" (
    if %WAIT_COUNT% lss 30 (
        timeout /t 1 /nobreak >nul
        set /a WAIT_COUNT+=1
        goto WAIT_CONDA
    )
)

:: 1) base 환경 커널 등록
call "%CONDA_ROOT%\Scripts\conda.exe" run -n base python -m ipykernel install --user --name base --display-name base

:: 2) testAI 가상환경 생성 및 기본 AI 라이브러리 설치
call "%CONDA_ROOT%\Scripts\conda.exe" create -y -n testAI -c conda-forge python=3.12 pip
call "%CONDA_ROOT%\Scripts\conda.exe" run -n testAI pip install jupyter notebook ipykernel numpy pandas scikit-learn matplotlib seaborn lightgbm optuna

:: 3) NVIDIA GPU 자동 감지 후 PyTorch(GPU 또는 CPU 버전) 설치
echo.
echo --- PyTorch 설치 환경 감지 중 ---
where nvidia-smi >nul 2>&1
if %errorlevel% equ 0 (
    echo [감지됨] NVIDIA GPU가 확인되었습니다. PyTorch GPU(CUDA) 버전을 설치합니다...
    call "%CONDA_ROOT%\Scripts\conda.exe" run -n testAI pip install torch torchvision torchaudio --index-url https://pytorch.org
) else (
    echo [미감지] NVIDIA GPU가 없거나 드라이버가 설치되지 않았습니다. PyTorch CPU 버전을 설치합니다...
    call "%CONDA_ROOT%\Scripts\conda.exe" run -n testAI pip install torch torchvision torchaudio --index-url https://pytorch.org
)

:: 4) testAI 커널 등록
call "%CONDA_ROOT%\Scripts\conda.exe" run -n testAI python -m ipykernel install --user --name testAI --display-name testAI

echo.
echo ====================================================
echo [설치 및 환경 구성 결과 자동 검증]
echo ====================================================

:: 1. Git 설치 및 사용자 설정 확인
if exist "%GIT_EXE%" (
    for /f "delims=" %%v in ('"%GIT_EXE%" --version') do echo [OK] Git 설치됨: %%v
    for /f "delims=" %%n in ('"%GIT_EXE%" config --global user.name') do echo      - user.name : %%n
    for /f "delims=" %%e in ('"%GIT_EXE%" config --global user.email') do echo      - user.email: %%e
) else (
    echo [FAIL] Git이 기본 경로에서 확인되지 않았습니다.
)

:: 2. VS Code 및 확장 프로그램 설치 확인
if exist "%LocalAppData%\Programs\Microsoft VS Code\Code.exe" (
    echo [OK] VS Code 설치됨
    echo --- 설치된 VS Code 확장 프로그램 목록 ---
    call "%VSCODE_CLI%" --list-extensions
) else (
    echo [FAIL] VS Code가 기본 경로에서 확인되지 않았습니다.
)

:: 3. Conda 가상환경 목록 확인
echo.
echo --- Conda 가상환경 목록 ---
if exist "%CONDA_ROOT%\Scripts\conda.exe" (
    call "%CONDA_ROOT%\Scripts\conda.exe" env list
) else (
    echo [FAIL] Anaconda가 정상적으로 설치되지 않았습니다.
)

:: 4. Jupyter 커널 등록 목록 확인
echo.
echo --- 등록된 Jupyter 커널 목록 ---
call "%CONDA_ROOT%\Scripts\conda.exe" run -n testAI jupyter kernelspec list

:: 5. testAI 주요 라이브러리 및 PyTorch CUDA 검증
echo.
echo --- testAI 라이브러리 및 PyTorch GPU 검증 ---
call "%CONDA_ROOT%\Scripts\conda.exe" run -n testAI python -c "import numpy, pandas, sklearn, matplotlib, seaborn, lightgbm, optuna, torch; print('[OK] 모든 AI 라이브러리 로드 성공! | PyTorch:', torch.__version__, '| CUDA 사용 가능:', torch.cuda.is_available(), '| GPU 장치:', torch.cuda.get_device_name(0) if torch.cuda.is_available() else 'CPU 전용')"

:: 종료 시간 기록 및 소요 시간 계산
for /f %%i in ('powershell -NoProfile -Command "[int](Get-Date -UFormat %%s)"') do set END_TIME=%%i
set /a ELAPSED=END_TIME-START_TIME
set /a MIN=ELAPSED/60
set /a SEC=ELAPSED%%60

echo.
echo ====================================================
echo 모든 작업이 완료되었습니다!
echo 총 소요 시간: %MIN%분 %SEC%초 (총 %ELAPSED%초)