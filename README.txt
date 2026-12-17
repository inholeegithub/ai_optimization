git, vscode, anaconda  순서대로 자동 설치 [ 대화 없이 무조건 설치함 ] 
[다운로드 받은 프로그램들 각각의 이름이 install_all_time.bat 에 있는 파일 이름들과 각각 정확하게 일치하는 확인해야 함.]

install_all_time.bat   
마우스 우클릭 --> "열기"  [ git, vscode, anaconda 설치함, 또한, testAI라고 하는 계산 환경을 하나 만들어 냄.  base 라는 계산 환경도 있음.]

특정 폴더 하나를 생성함. 예를 들어, testAI 라는 폴더를 생성함. [계산 환경 이름과 동일하게 잡으면 편리함.]
그 폴더로 이동함. 그 곳에서 아래 명령어 실행함.  vscode를 실행함. [물론, 대신에, 주피터 노트북을 실행할 수도 있음.]
code .

다른 방식:
윈도우 시작, 탐색 --> Anaconda Prompt 앱 클릭 --> cd testAI  --> code .  [명령어 실행] [codex, claude, gemini와 통신이 가능함.] [codex app 사용하는 것과 상보적 관계에 있음.]
윈도우 시작, 탐색 --> Anaconda Prompt 앱 클릭 --> cd testAI --> jupyter notebook [ 명령어 실행 ]


확장자 ".ipynb"로 프로그램 파일 이름을 정해줌.  예를 들어 abcd20261217.ipynb  처럼. 
주피터 노트북 형식으로 프로그램 소스를 보면서 실행하고 실행 결과를 동시에 프로그램 소스 아래 부분에 저장함. 
우측/상단에서 커널을 선택함.  base, 또는 testAI 둘 중 하나를 선택함.  Python Environment 에서 선택할 수 있음.
우측에서 특정 언어를 선택함. Python을 선택함.


start, 탐색 --> Anaconda Prompt 앱 --> 클릭
(base) conda install pip
(base) pip install ipykernel
(base) python -m ipykernel install --user --name base  --display-name "base"

start, 탐색 --> Anaconda Prompt 앱  --> 클릭 
(base) conda create -n testAI
(base) conda activate testAI
(testAI) conda install pip
(testAI) pip install jupyter notebook ipykernel
(testAI) python -m ipykernel install --user --name testAI  --display-name "testAI"


(base) conda env list
(base) conda env remove testAI    [특정 계산 환경을 지우고 싶을 떄] 

conda install pytorch torchvision torchaudio pytorch-cuda=12.1 -c pytorch -c nvidia
python -c "import torch; print(torch.cuda.is_available()); print(torch.cuda.get_device_name(0))"


conda install pip  &  pip install ipykernel  &  python -m ipykernel install --user --name base  --display-name "base" 

conda create -n testAI  & conda activate testAI
conda install pip   
pip install jupyter notebook ipykernel 
python -m ipykernel install --user --name testAI  --display-name "testAI"





import matplotlib.pyplot as plt

x = [1, 2, 3, 4, 5]
y1 = [10, 15, 13, 18, 20]
y2 = [8, 12, 16, 14, 19]

plt.figure(figsize=(8, 5))

# 1. 빈 사각형 (marker='s', markerfacecolor='none')
plt.plot(
    x, y1,
    marker='s',                 # 's': 사각형 (square)
    markersize=8,               # 마커 크기
    markerfacecolor='none',     # 내부 색상 비우기 (투명)
    markeredgecolor='royalblue',# 테두리 색상
    markeredgewidth=1.5,        # 테두리 두께
    color='royalblue',          # 선 색상
    label='빈 사각형 (Square)'
)

# 2. 빈 삼각형 (marker='^', markerfacecolor='none')
plt.plot(
    x, y2,
    marker='^',                 # '^': 위쪽 삼각형 (triangle_up)
    markersize=9,
    markerfacecolor='none',     # 내부 색상 비우기 (투명)
    markeredgecolor='crimson',  # 테두리 색상
    markeredgewidth=1.5,
    color='crimson',
    linestyle='--',
    label='빈 삼각형 (Triangle)'
)

plt.title('Hollow Markers Example')
plt.legend()
plt.grid(True, linestyle=':', alpha=0.6)
plt.show()





1. 에디터 화면 우측 상단의 커널 선택(Select Kernel) 버튼을 클릭합니다.
2. 상단 중앙에 나타나는 드롭다운 메뉴에서 Python 환경(Python Environments)...을 선택합니다.
3. 목록에서 앞서 활성화했던 아나콘다 가상환경(가상환경이름)을 클릭합니다.



VS Code에서 Codex를 쓰려면 확장 프로그램 Codex – OpenAI's coding agent를 설치한 뒤, 패널을 열어 ChatGPT 계정(또는 API 키)으로 로그인하면 됩니다. (ChatGPT Plus 이상 요금제 계정으로 연동하는 경우가 일반적입니다.)

1. 확장 설치

1. VS Code 왼쪽 Extensions(Ctrl+Shift+X / Cmd+Shift+X)에서 Codex를 검색합니다.
2. 제공업체가 OpenAI인지 확인하고 설치합니다.
3. 설치 후 사이드바나 보조 사이드바에 생긴 Codex/ChatGPT 아이콘을 누릅니다 (안 보이면 커맨드 팔레트에서 Codex를 검색해 엽니다).

2. 로그인

1. Codex 패널에서 Sign in with ChatGPT (또는 API 키 사용 옵션)를 선택합니다.
2. 기본 브라우저가 열리면 ChatGPT 계정 이메일·비밀번호 및 2단계 인증을 마치고 권한을 승인합니다.
3. VS Code로 돌아와 패널에 입력창이 활성화되면 연결 완료입니다. (로그인 전에 커스텀 프로바이더를 먼저 넣어두면 계정·API 오류 구분이 꼬일 수 있으니 공식 로그인부터 끝내는 편이 안전합니다.)

3. 기본 사용법 및 팁

• 작업 폴더 열기: 프로젝트 폴더를 열어 두어야 파일 구조와 컨텍스트를 제대로 잡습니다.
• 범위 지정: 열린 파일이 자동 반영되며, 특정 구간만 드래그한 뒤 리팩터링·테스트 추가·오류 분석을 요청할 수 있습니다.
• 변경 검토: 제안된 수정은 diff로 확인 후 반영하고, 민감한 파일은 컨텍스트에 섞이지 않게 닫아 두는 것이 좋습니다.
• 권한·추론 설정: 승인 요청을 줄이려면 실행 모드(예: Agent / Full access)를 조정하고, 작업 난이도에 맞춰 모델·추론 강도를 선택합니다.
• Windows 참고: 환경에 따라 WSL 기반 사용이나 네트워크/프록시 점검이 필요할 수 있으며, 설치·초기 세팅 흐름은 VS Code에서 Codex 시작하는 법 가이드나 Codex VS Code Windows 가이드에서도 확인할 수 있습니다.

github 개인 계정에서 리파지토리 생성함.
PC에서는 작업 폴더에서 아래와 같은 명령어들을 실행시킴.   [최초로 원격 저장을 수행하는 모습.]
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin <저장소_URL.git>
git push -u origin main


PC에서 프로젝트를 직접 가져올 때, 특정 폴더에 위치한 상태에서 아래 명령어 수행함. 
git clone <저장소_URL.git>

git clone <저장소_URL>로 로컬에 내려받은 뒤, VS Code나 터미널에서 작업하고 add → commit → push로 동기화합니다.
