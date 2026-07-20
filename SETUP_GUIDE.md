# 🚀 AI Fitness Coach 초기 세팅 가이드 (Windows용)

이 문서는 프로젝트에 처음 참여하는 팀원(및 AI Agent)이 Windows 환경에서 개발 환경을 구축하고 앱을 실행하기 위한 단계별 지침을 담고 있습니다.

---

## 1. 필수 도구 설치

### 1-1. Git & GitHub Desktop (권장)
- **설치**: [GitHub Desktop](https://desktop.github.com/)을 설치하면 Git도 함께 설치되며 UI로 쉽게 관리할 수 있습니다.
- **초대**: GitHub 리포지토리 관리자에게 계정을 알려주고 초대를 수락하세요.

### 1-2. Flutter SDK
- **버전**: Flutter `3.44.4` (Dart `3.12.2`)
- **설치**: [Flutter 공식 사이트](https://docs.flutter.dev/get-started/install/windows)의 지침에 따라 SDK를 내려받고 환경 변수(PATH)를 설정하세요.
- **확인**: 터미널(PowerShell)에서 `flutter doctor`를 실행하여 모든 항목이 체크되었는지 확인합니다.

### 1-3. Node.js (개발 지원 도구용)
- **버전**: Node.js `22.x` 또는 `24.x` (LTS 버전 권장)
- **설치**: [Node.js 공식 사이트](https://nodejs.org/)에서 설치합니다.
- *참고: 현재 시스템에는 Node.js가 설치되어 있지 않을 수 있으므로, 신규 참여자는 설치가 필요합니다.*

### 1-4. Android Studio
- **설치**: [Android Studio](https://developer.android.com/studio) 설치 후 **Android SDK**, **Android SDK Command-line Tools**를 반드시 설치해야 합니다.

---

## 2. 프로젝트 클론 및 초기 설정

1. **저장소 복제**:
   ```bash
   git clone https://github.com/sin132501-cell/ai_fitness_coach.git
   cd ai_fitness_coach
   ```
2. **패키지 설치**:
   ```bash
   flutter pub get
   ```
3. **코드 생성 (DB 등)**:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

---

## 3. 실물 기기 연결 및 앱 실행

이 프로젝트는 카메라와 블루투스(BLE)를 사용하므로 **실물 안드로이드 기기** 사용을 강력히 권장합니다.

1. **기기 설정**:
   - 휴대폰 **설정 > 휴대전화 정보 > 빌드 번호** 7번 연타하여 '개발자 옵션' 활성화.
   - **개발자 옵션 > USB 디버깅** 활성화.
2. **PC 연결**: USB 케이블로 연결 후, 휴대폰에서 'USB 디버깅 허용' 팝업 승인.
3. **연결 확인**: 터미널에서 `flutter devices`를 입력하여 본인의 기기가 목록에 뜨는지 확인합니다.
4. **앱 실행**:
   - Android Studio 상단의 실행 버튼(Run)을 누르거나, 터미널에서 `flutter run` 실행.

---

## 4. AI Agent 활용 팁
- 이 프로젝트에는 [PROJECT_POLICY.md](PROJECT_POLICY.md)가 있습니다. 새로운 AI Agent를 사용한다면 가장 먼저 이 파일을 읽게 하세요.
- "이 프로젝트의 정책을 읽고 가이드에 따라 작업을 시작해줘"라고 요청하면 됩니다.

---
**최종 업데이트**: 2026-06-27
**작성자**: AI Assistant (Lead Agent)
