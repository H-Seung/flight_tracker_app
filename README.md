# 작동 순서
### 1. [Broker] 관리자 권한으로 cmd 창을 열어 mosquitto 실행 

<img src="./readme_figure/1.mosquitto실행화면.png" width="540px" title="mosquitto_run"/>

**<mqtt 실행 명령어>** 

**`cd C:\Program Files\mosquitto` : mosquitto 설치 폴더로 이동**

**`mosquitto -c mosquitto.conf -v` : mosquitto 실행**

**<참고 명령어>**

`tasklist | findstr mosquitto` : mosquitto 프로세스 확인

`netstat -ano | findstr :1883` : 1883 포트에서 실행되는 프로세스 확인

`taskkill /F /IM mosquitto.exe` : mosquitto 프로세스 종료

### 2. [센서] publish (여기서는 생략됨) 
- 데이터 송신 과정
- 해당 프로젝트에서는 'mqtt_publish/20241010svd.txt' 데이터 이용 

### 3. [Broker] publish 실행 
<img src="./readme_figure/3.publish실행화면.png" width="590px" title="publish_run"/>

- 데이터 송신 과정
- 'mqtt_publish/mqtt_publish.py' 실행
  - 위 txt 파일 한줄씩 읽어 MQTT 로 발행

### 4. [태블릿] flutter 프로젝트 (lib/main.dart) 실행
- 앱 시작화면
<img src="./readme_figure/2.앱시작화면.png" width="590px" title="app_start"/>
- 앱 실행화면
<img src="./readme_figure/4-1.앱실행화면.png" width="590px" title="app_run"/>

[프로젝트 파일 (lib 폴더 내) 설명]
- main.dart
  - 앱 메인구조
  - MQTT 서비스 초기화 및 연결 설정
  - 메인 UI 레이아웃 구성 (지도화면, 정보패널 배치)
- mqtt_service.dart
  - subscribe
  - mqtt 브로커 연결 및 관리 
- track_data.dart
  - UAM 위치 데이터 정의 
  - json -> dart 객체 변환 로직
  - 위치,속도,고도 등 데이터 구조 정의
- track_provider.dart
  - 실시간 트래킹 데이터 업데이트 및 저장
  - 히스토리(최근 100개 데이터) 관리
- map_screen.dart
  - 지도화면 구현, 지도 인터랙션 처리
  - UAM 위치 실시간 표시
- info_panel.dart
  - UAM 상세정보 표시 패널
---
(참고) MVVM 모델 사용
- M(data model) : track_data.dart
- V(view) : map_screen.dart, info_panel.dart
- VM(view model) : track_provider.dart
- 서비스 계층 : mqtt_service.dart

---
# 개발 필요사항 
- [ ] 아이콘 변경
- [ ] 하드코딩 말고 ip 주소를 환경변수(.ini)로 설정
- [ ] 구글 맵(위성) 으로 바꾸는 것 고려
- [x] 데이터가 들어오면 지도 화면이 뜨는 것이 아니라 (로딩표시만 뜸), 앱 실행부터 지도 띄우도록 변경
- [x] 위치 데이터가 들어오면 해당 지점으로 지도가 이동하도록 변경
- [x] 이동 경로 추가
- [ ] OSM(오픈스트리트맵)에서 타일서버 교체 (지속적인 앱서비스는 차단됨) -> Thunderforest, Mapbox, MapTiler 등의 API 키를 발급받아 사용 필요

