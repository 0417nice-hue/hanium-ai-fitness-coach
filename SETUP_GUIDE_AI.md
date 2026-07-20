# 🛠️ AI Fitness Coach 초기 세팅 및 AI 에이전트 설정 가이드

이 문서는 새로운 팀원이나 AI 에이전트가 프로젝트에 참여할 때 필요한 환경 설정과 도구, 그리고 안드로이드 스튜디오 내 에이전트 설정 방법을 안내합니다.

---

## 1. 기본 환경 요구사항
- **OS**: Windows 10/11 (권장)
- **Flutter SDK**: `^3.12.2` (pubspec.yaml 기준)
- **Dart SDK**: `^3.0.0` 이상
- **Android Studio**: Ladybug (2024.2.1) 이상 권장
- **Git**: 최신 버전

---

## 2. 필수 도구 설치 및 설정

### 1) Flutter & Dart
- Flutter 공식 홈페이지 가이드에 따라 SDK를 설치하고 환경 변수를 설정합니다.
- 터미널에서 `flutter doctor`를 실행하여 모든 항목이 체크되었는지 확인합니다.

### 2) VS Code 또는 Android Studio 플러그인
- **Flutter**: 필수 설치
- **Dart**: 필수 설치
- **Riverpod Snippets**: 상태 관리 개발 효율 향상 (권장)

---

## 3. 안드로이드 스튜디오 AI 에이전트 설정

이 프로젝트는 AI 에이전트와의 협업을 중시합니다. 안드로이드 스튜디오의 **AI 코어(Gemini/Copilot 등)**를 설정하는 방법입니다.

### 1) AI 에이전트 활성화
- **View -> Tool Windows -> AI Assistant** (또는 Gemini) 메뉴를 엽니다.
- 프로젝트 컨텍스트를 공유하기 위해 로그인을 진행합니다.

### 2) 프로젝트 정책 파일 연결
- AI 에이전트에게 [PROJECT_POLICY.md](./PROJECT_POLICY.md) 파일을 읽게 하여, **스티치 디자인(Stitch Design)** 준수와 **Conventional Commits** 규칙을 학습시킵니다.
- 에이전트에게 다음과 같이 명령하세요:
  > "이 프로젝트의 `PROJECT_POLICY.md`와 `HANDOVER.md`를 먼저 읽고 내 질문에 답해줘."

---

## 4. 프로젝트 초기화 (Terminal 실행)

저장소를 클론한 후, 다음 명령어를 순서대로 실행하여 의존성을 설치하고 코드를 생성합니다.

```bash
# 1. 패키지 설치
flutter pub get

# 2. Drift(Database) 및 모델 코드 생성
# 변경 사항이 있을 때마다 실행해야 합니다.
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## 5. 실행 및 테스트

### 안드로이드 에뮬레이터 또는 실기기 연결
- 이 프로젝트는 **Camera**와 **BLE(Bluetooth Low Energy)** 기능을 사용하므로, 가능하면 **실제 안드로이드 기기**에서 테스트하는 것을 강력히 권장합니다.

### 실행 명령어
```bash
flutter run
```

---

## 6. 협업 규칙 (필독)
- **디자인**: 모든 UI는 1px 오차 없이 정밀하게 작업합니다.
- **커밋**: `feat`, `fix`, `docs`, `style` 접두어를 사용하는 Conventional Commits를 준수합니다.
- **인수인계**: 작업 완료 후 반드시 `HANDOVER.md`를 업데이트합니다.

---
**최종 업데이트**: 2026-06-27
**담당**: AI Assistant
