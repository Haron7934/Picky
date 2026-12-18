# PICKY APK 만들기 (PC 없이 스마트폰으로 진행)

이 ZIP은 Flutter 소스코드와 GitHub 클라우드 빌드 워크플로를 포함합니다.
현재 ZIP 자체가 APK는 아닙니다. GitHub Actions가 클라우드에서 APK를 빌드합니다.

## 필요한 것
- GitHub 계정
- 스마트폰 브라우저
- ZIP 압축을 풀 수 있는 앱

## 진행 순서
1. GitHub에서 새 저장소(repository)를 만듭니다. 예: `picky-app`
2. 이 ZIP을 스마트폰에서 압축 해제합니다.
3. 압축 해제한 프로젝트 안의 파일과 폴더를 GitHub 저장소의 `main` 브랜치에 업로드합니다.
   - `.github/workflows/android-apk.yml` 파일도 반드시 포함해야 합니다.
   - 숨김 폴더 `.github`가 업로드되지 않으면 GitHub 웹에서 해당 폴더와 파일을 직접 생성합니다.
4. GitHub 저장소의 **Actions** 탭에서 `Build PICKY Android APK`를 선택합니다.
5. **Run workflow**를 누릅니다.
6. 빌드가 성공하면 실행 결과 아래 **Artifacts**에서 `picky-android-apk`를 내려받습니다.
7. ZIP 압축을 풀고 `app-release.apk`를 갤럭시에 설치합니다.

## 알아둘 점
- Android APK 빌드는 클라우드에서 진행하므로 PC가 없어도 됩니다.
- iOS 앱 빌드와 App Store 배포는 별도 Apple 개발자 계정 및 서명 설정이 필요합니다.
- 첫 화면은 현재 기본 UI 시제품입니다. 게임 메뉴는 아직 실제 게임 기능과 연결되지 않았습니다.
- 음성 입력, 다중 기기 게임방, 국가별 공식 로또 규칙은 다음 개발 단계에서 구현·검증해야 합니다.
