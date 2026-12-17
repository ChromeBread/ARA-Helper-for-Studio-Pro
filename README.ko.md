# ARA Helper for Studio Pro

[English](README.md) | [日本語](README.ja.md) | **한국어** | [Bahasa Indonesia](README.id.md) | [Français](README.fr.md) | [繁體中文](README.zh-TW.md)

Fender Studio Pro 8에서 Melodyne이나 Synthesizer V 같은 ARA 플러그인을 쓰는 분들을 위한 도구와 설명 모음입니다.

- **ARA 런처**: Studio Pro를 "Studio One.exe"라는 이름으로 실행하는 바로 가기를 만듭니다. Studio One용으로 만들어진 ARA 플러그인이 호스트를 올바르게 인식하게 됩니다.
- **페이드 설정 스크립트**: Melodyne(또는 직접 고른 플러그인)을 이벤트 FX로 넣을 때 "Process Volume after Event Effects"를 자동으로 켭니다.
- **증상별 해결법**: Melodyne을 넣은 이벤트에서 "이벤트 이음매의 소리가 커진다", "말끝이 사라진다"는 증상의 원인과 해결법입니다.

Studio Pro 자체의 파일은 바꾸지 않습니다. 파일을 추가할 뿐이므로 언제든 깔끔하게 되돌릴 수 있습니다.

> 개인이 만든 비공식 도구입니다. Fender, Celemony, Dreamtonics와는 관계가 없습니다.
> 여기에 적은 내용은 모두 Studio Pro를 평소처럼 사용하고 내보낸 소리를 측정하는 테스트를 여러 번 거듭해 확인한 결과입니다.

Studio Pro의 메뉴와 버튼 이름은 영어 표시 그대로 적었습니다.

## 준비

[Releases](../../releases)에는 zip이 두 개 있습니다. `ARAHelper.exe`가 있는지만 다르고 내용은 같습니다.

| 파일 | 이런 분께 |
|---|---|
| `ARA_Helper_for_Studio_Pro_1.1.0_exe.zip` | 대부분의 분. `ARAHelper.exe`를 더블 클릭하면 창이 열립니다 |
| `ARA_Helper_for_Studio_Pro_1.1.0.zip` | exe를 실행하고 싶지 않은 분. PowerShell 스크립트로 창을 엽니다 |

1. 둘 중 하나를 내려받아 원하는 곳에 압축을 풉니다.
2. 처음 쓰기 전에:
   - **exe 포함판**: `ARAHelper.exe`에는 디지털 서명이 없어서 Windows SmartScreen이나 백신 프로그램이 경고할 수 있습니다. "Windows의 PC 보호"가 나오면 "추가 정보" → "실행"을 누르세요. `ARAHelper.exe`는 같은 폴더의 `ARAHelperGUI.ps1`을 콘솔 창 없이 열 뿐입니다. 모든 작업은 스크립트가 하며, 그 내용은 텍스트로 읽을 수 있습니다.
   - **스크립트판**: `ARAHelper.ps1`과 `ARAHelperGUI.ps1`을 오른쪽 클릭 → 속성 → 아래쪽의 "차단 해제"에 체크 → 확인. 인터넷에서 내려받은 스크립트는 Windows가 만일을 위해 막을 때가 있습니다. 이 작업으로 그 차단을 풉니다.

창과 메시지는 English, 日本語, 한국어, Bahasa Indonesia, Français, 繁體中文으로 표시할 수 있습니다. 창 오른쪽 위의 "Language"에서 고르세요. 처음에는 Windows 표시 언어로 열립니다(어느 것에도 해당하지 않으면 English).

## 창 사용법

`ARAHelper.exe`를 더블 클릭합니다(exe 포함판). 스크립트판에서는 `ARAHelperGUI.ps1`을 오른쪽 클릭하고 "PowerShell에서 실행"을 고릅니다.

1. "Studio Pro 위치"를 확인합니다. 비어 있으면 "찾아보기..."로 `Studio Pro.exe`를 고릅니다.
2. 원하는 옵션에 체크하고 "만들기"를 누릅니다. 관리자 권한이 필요하면 창을 관리자로 다시 열지 묻습니다.
3. "실행"을 누르면 Studio One.exe로 실행됩니다. 다음부터는 바탕 화면의 "Studio Pro (ARA Helper)" 바로 가기로 실행할 수 있습니다.

<p><img src="docs/images/tool-window-en.png" alt="ARA Helper 창" width="280"></p>

**Studio Pro를 업데이트한 뒤에는 "만들기"를 다시 누르세요.** 예전 링크를 휴지통으로 옮기고 새로 만듭니다.

**Studio One.exe로 실행되고 있는지 확인하는 방법**
- 작업 관리자에서 "세부 정보" 탭을 엽니다. "이름" 열이 `Studio One.exe`이면 성공입니다.
- "프로세스" 탭과 창 제목에는 "Studio Pro"라고 나옵니다. 같은 파일이므로 정상입니다.

<p><img src="docs/images/taskmgr-details-ja.png" alt="작업 관리자의 세부 정보 탭에 나온 Studio One.exe"></p>

설정(`%APPDATA%\Fender\Studio Pro 8`)은 평소의 Studio Pro와 공유됩니다.

## 증상별 문제 해결

### 먼저 알아 두면 좋은 말

| 말 | 뜻 |
|---|---|
| 이벤트 | 트랙에 놓인 오디오 덩어리(파형이 그려진 부분)입니다. |
| 크로스페이드 | 두 이벤트가 겹치는 곳에서 앞 소리를 줄이면서 다음 소리를 키워 매끄럽게 잇는 것입니다. 겹친 부분에 "X" 같은 선이 나타납니다. |
| X 키 | 이벤트를 고르고 X를 누르면 겹친 곳과 이음매에 크로스페이드를 붙입니다(메뉴의 "Create Crossfades"와 같습니다). |
| 렌더 | Melodyne 등으로 고친 소리를 일반 오디오 파일로 써서 이벤트를 바꾸는 것입니다. 인스펙터의 Event FX 영역에 있는 버튼으로 합니다. |

<p><img src="docs/images/crossfade-before-en.png" alt="겹치기만 한 두 이벤트 (크로스페이드 없음)"> <img src="docs/images/crossfade-after-en.png" alt="X를 누른 뒤 (겹친 곳에 크로스페이드)"></p>

왼쪽: 겹치기만 한 이벤트. 오른쪽: 둘 다 고르고 X를 누른 뒤.

### 증상과 해결법

**A. ARA 플러그인의 기능이 일부만 쓰인다 / Studio Pro에서 작동하지 않는다**
→ [ARA 런처](#창-사용법)를 쓰세요.

**Synthesizer V를 쓰는 분께** (Synthesizer V Studio 2 Pro 2.3.1로 확인)
- 런처로 실행하면 Synthesizer V는 Studio Pro를 "Studio One"으로 인식합니다. 평소처럼 실행하면 "Unknown"으로 나옵니다. Synthesizer V의 Menu → Help → About에 있는 "Host" 칸에서 확인할 수 있습니다.
- 2.3.1에서는 평소처럼 실행해도 ARA 풀 모드가 작동했고, 내보낸 소리도 어느 쪽이든 완전히 같았습니다. 이전 버전(2.1–2.2)에서는 평소처럼 실행하면 풀 모드가 작동하지 않았다는 보고가 있습니다. 이전 버전을 쓰는 경우나, 앞으로의 버전에서 인식이 엄격해질 경우에 런처가 도움이 됩니다.
- Synthesizer V를 넣어 저장한 송은 어느 방법으로 만들거나 열어도 노랫소리가 남아 있었습니다.

<p><img src="docs/images/sv-host-studio-one-ja.png" alt="Host 칸: Studio One"> <img src="docs/images/sv-host-unknown-ja.png" alt="Host 칸: Unknown"></p>

왼쪽: 런처로 실행. 오른쪽: 평소대로 실행. ("ホスト"는 "Host"라는 뜻입니다.)

**B. 이벤트 이음매에서 소리가 갑자기 커지거나 두 겹으로 들린다**
(Melodyne으로 고친 음정이 원래대로 돌아간 것처럼 들릴 수도 있습니다.)
- **원인**: 이음매의 크로스페이드가 사라져 앞 소리와 다음 소리가 둘 다 끝까지 울립니다. 다음과 같은 조작 뒤에 일어납니다.
  - 크로스페이드가 겹친 곳 안에서 이벤트를 분할(Alt+X)했다
  - 페이드 핸들을 너무 많이 끌었다
  - 이벤트 끝을 늘려 다음 이벤트에 겹치기만 했다
- **해결법**: 이어진 이벤트를 모두 고르고 **X 키**를 누르세요.
- Melodyne 편집은 사라지지 않았습니다. X를 누르면 다시 제대로 들립니다.

<p><img src="docs/images/split-lost-fade-en.png" alt="크로스페이드 안에서 분할한 직후"></p>

크로스페이드가 겹친 곳 안에서 Alt+X로 분할한 직후입니다. 오른쪽 이벤트에 페이드 인이 없습니다.

**C. 말끝이 사라지거나 잘린다**
특히 "방금까지 들렸는데 렌더하니 사라졌다", "다른 테이크로 바꾸니 사라졌다"는 경우입니다.
- **원인**: 앞 이벤트의 말끝이 다음 이벤트 아래에 숨어 겹쳐 있습니다. 이벤트에 Melodyne이 들어 있는 동안은 그 부분도 울립니다. 그런데 렌더하거나 Melodyne이 없는 이벤트로 바꾸면 다음 이벤트에 가려 울리지 않게 됩니다.
- **해결법**: 겹친 이벤트를 고르고 **X 키**를 누르세요. 말끝이 다음 소리로 매끄럽게 넘어갑니다.
- 다른 방법으로, 트랙 인스펙터에서 "Play overlaps"를 켜도 말끝이 울립니다. 다만 그 트랙에서는 겹친 곳이 모두 두 소리를 내므로, 다른 이음매에서 소리가 두 겹이 될 수 있습니다. 보통은 X 키를 권합니다.

<p><img src="docs/images/play-overlaps-en.png" alt="트랙 인스펙터의 Play overlaps"></p>

**D. Melodyne을 넣은 이벤트에서 페이드나 이벤트 볼륨이 제대로 안 먹힌다**
- **원인**: 이벤트 볼륨과 페이드가 Melodyne 처리 **앞**에 걸리도록 설정되어 있습니다.
- **해결법**: 이벤트를 고르고, 인스펙터의 Event FX 영역에서 "Tail" 왼쪽 아이콘을 주황색(켬)으로 하세요. Melodyne을 넣을 때마다 자동으로 켜려면 [페이드 설정 스크립트](#페이드-설정-스크립트)를 쓰세요.
- Studio Pro 8.2.2에서는 평소의 "Edit with Melodyne"(Ctrl+M)으로도 처음부터 켜져 있었습니다.

<p><img src="docs/images/eventfx-tail-on-en.png" alt="Tail 왼쪽 아이콘이 주황색 (켬)"> <img src="docs/images/eventfx-tail-off-en.png" alt="Tail 왼쪽 아이콘이 흰색 (끔)"></p>

왼쪽: 켬(주황색). 오른쪽: 끔(흰색).

**E. 방송할 때 Studio Pro 창이 까맣게 되거나 플러그인 창이 나오지 않는다**
→ [방송 소프트웨어로 화면을 캡처하는 경우](#방송-소프트웨어로-화면을-캡처하는-경우)를 보세요.

**헷갈릴 때는**: Melodyne을 넣은 이벤트를 겹치거나 분할한 뒤에는 이어진 이벤트를 모두 고르고 X를 누르세요. B와 C 모두 해결됩니다.

## 페이드 설정 스크립트

1. 창에서 "Melodyne 페이드 스크립트도 설치"에 체크하고 "만들기"를 누른 뒤 Studio Pro를 다시 실행합니다.
2. 새 명령 "Audio → Insert Event FX (Volume after FX)"가 생깁니다. 오디오 이벤트를 고르고 실행하면 "Process Volume after Event Effects"가 켜진 상태로 Melodyne이 들어갑니다.
3. 매크로로 쓰려면 `Macros\Melodyne (Volume after FX).studioonemacro`를 아래 "매크로 불러오기"대로 불러옵니다. 키보드 단축키를 지정해 평소의 "Edit with Melodyne" 대신 쓰세요.

### 매크로 불러오기

1. Studio Pro 메뉴에서 "Studio Pro → Macro Organizer"를 엽니다.
2. 아래쪽의 "Show Macros Folder in Explorer/Finder"를 누르고, 열린 폴더에 원하는 매크로 파일(`.studioonemacro`)을 복사합니다.
3. Macro Organizer에서 "Refresh"를 누르면 목록에 매크로가 나타납니다.
4. "Studio Pro → Keyboard Shortcuts..."에서 "Macros" 아래의 매크로를 고르고, 키를 입력해 "Assign"을 누릅니다. 이벤트를 고르고 그 키를 누르면 실행됩니다.

<p><img src="docs/images/macro-organizer-en.png" alt="Macro Organizer" width="420"></p>

Studio Pro 8.2.2의 Macro Organizer에는 "Import" 버튼이 없으며, 이 방법으로 불러올 수 있었습니다.

### Melodyne 이외의 플러그인에 쓰기

Synthesizer V나 다른 플러그인용으로도 같은 매크로를 만들 수 있습니다.

1. 자동으로 넣고 싶은 플러그인을 평소처럼 이벤트 FX로 넣고 송을 저장합니다(녹음이나 편집은 필요 없습니다).
2. "다른 플러그인용 매크로 만들기..."를 누르고 그 송(`.song`)을 고릅니다.
3. 송 안의 이벤트 FX마다 "플러그인 이름 (Volume after FX)"라는 매크로가 `Macros` 폴더에 만들어집니다. 폴더가 자동으로 열립니다.
4. 원하는 매크로를 위의 "매크로 불러오기"대로 불러옵니다.

- 송은 읽기만 하고 바꾸지 않습니다.
- 같은 이름의 매크로가 이미 있으면 그대로 둡니다.

### 알아 두면 좋은 점

- Studio Pro 8.2.2에서는 기본 "Edit with Melodyne"(Ctrl+M)으로도 이 설정이 이미 켜져 있었습니다. 이 명령은 설정이 꺼진 채로 들어가는 다른 방법으로 플러그인을 넣을 때나, 이전 버전으로 만든 송에 도움이 됩니다.
- 인스펙터의 Event FX 영역에서 "Tail" 왼쪽 아이콘이 이 설정입니다(주황색 = 켬, 흰색 = 끔).
- 이미 Melodyne이 들어 있는 이벤트는 이벤트를 고르고 인스펙터에서 "Process Volume after Event Effects"를 직접 체크하세요(스크립트는 플러그인을 넣을 때만 켭니다).
- **이 스크립트로는 증상 B와 C가 고쳐지지 않습니다.** 그것은 X 키로 고치세요.

## 방송 소프트웨어로 화면을 캡처하는 경우

방송 소프트웨어의 창 캡처는 창을 exe 이름과 함께 기억하는 경우가 많습니다. 런처로 실행하면 exe 이름이 `Studio One.exe`가 되므로, 기존 소스가 Studio Pro를 찾지 못해 **방송 화면이 까맣게 될 수 있습니다**.

- 소스 설정을 열고 `[Studio One.exe]` 쪽 창을 다시 고르세요.
- 평소 실행과 런처를 번갈아 쓴다면 소스를 두 개 두는 것이 안전합니다.
- 디스플레이 캡처(모니터 전체)는 영향을 받지 않습니다.

시청자에게 플러그인 창이 보이지 않으면 다음도 확인하세요.
- 별도 창으로 연 플러그인은 창 캡처에 나오지 않습니다. Studio Pro 안에서 열거나 디스플레이 캡처를 쓰세요.
- Studio Pro 안에서도 까맣거나 비어 있으면 캡처 방식을 "Windows 10 (1903 이상)" 같은 새로운 방식으로 바꾸세요.

## 제거

창에서 "제거..."를 누릅니다. 확인 창은 처음에 "아니요"가 선택되어 있습니다. 이 도구가 만든 것만 **휴지통으로** 옮깁니다.

- Studio Pro 폴더의 `Studio One.exe`(하드 링크)
- 바탕 화면과 시작 메뉴의 바로 가기(이전 버전의 이름으로 만든 것 포함)
- 페이드 설정 스크립트(Studio Pro 폴더의 `Scripts\cbapps.volumeafterfx.package`)
- 창에서 고른 언어 설정(`%APPDATA%\CBApps\ARA Helper for Studio Pro`)

예전에 제거 프로그램이 관계없는 폴더까지 지워 버린 게임이 있었습니다. 그런 일이 일어나지 않도록, 이 도구는 자신이 만든 파일을 이름으로 하나씩 확인한 뒤 휴지통으로 옮기기만 합니다. 완전히 지우지 않으므로 실수해도 되돌릴 수 있습니다. Studio Pro 자체와 설정은 그대로 남습니다.

**불러온 매크로는 Studio Pro 안에서 지우세요.** 매크로 폴더에 복사한 매크로는 이 도구가 지우지 않습니다. Studio Pro의 Macro Organizer를 열고 "... (Volume after FX)" 매크로를 골라 "Delete"를 누르세요. 키보드 단축키를 지정했다면 먼저 지우세요. "Studio Pro → Keyboard Shortcuts..."에서 "Macros" 아래의 매크로를 고르고, 키를 골라 "Remove"를 누릅니다. 테스트에서는 "Delete"로 매크로 폴더의 파일은 지워졌지만 단축키는 남아 있었고, 같은 매크로를 다시 불러오자 되살아났습니다.

마지막으로 압축을 푼 폴더(`ARA_Helper_for_Studio_Pro`)를 직접 휴지통으로 옮기세요. 도구가 만든 매크로 파일도 그 안에 있으므로 함께 정리됩니다.

## 요구 사항

- Windows 11 / Windows PowerShell 5.1
- Fender Studio Pro 8.2.2 (Studio Pro 폴더가 NTFS 드라이브에 있어야 합니다)
- 테스트한 플러그인: Melodyne 5, Synthesizer V Studio 2 Pro 2.3.1

## 기타

- **데이터**: 이 도구는 어떤 데이터도 수집하지 않으며 인터넷에 연결하지 않습니다. 저장하는 것은 창에서 고른 언어뿐입니다.
- **업데이트**: 업데이트 확인이나 자동 업데이트는 없으며 계획도 없습니다. 새 버전은 [Releases](../../releases)에서 직접 내려받으세요.

## 라이선스와 크레딧

- [MIT License](LICENSE)
- 개발: ChromeBread feat. BlackDream
- Fender, Studio Pro, Studio One은 Fender Musical Instruments Corporation의 상표 또는 등록 상표입니다. Melodyne은 Celemony Software GmbH의 상표입니다. Synthesizer V는 Dreamtonics Co., Ltd.의 상표입니다.

---

## 자세히 (개발자용)

여기부터는 더 자세히 알고 싶은 분이나 Studio Pro용 스크립트와 도구를 만드는 분을 위한 내용입니다. 모두 Studio Pro를 평소처럼 조작하고 내보낸 소리를 측정해 확인했습니다.

### 파일

| 파일 | 역할 |
|---|---|
| `ARAHelper.ps1` | 본체 스크립트(명령줄). 하드 링크, 바로 가기, 스크립트 설치, 매크로, 제거 |
| `ARAHelperGUI.ps1` | 창. 같은 프로세스에서 `ARAHelper.ps1`을 호출합니다 |
| `ARAHelper.exe` | exe 포함판에만 있습니다. 콘솔 창 없이 `ARAHelperGUI.ps1`을 엽니다. 소스: `launcher\Launcher.cs` |
| `lang\` | 언어별 문장. `en.psd1`이 기본이며, 다른 언어에 없는 항목은 영어로 나옵니다 |
| `FadeFix\` | 페이드 설정 스크립트의 내용. 설치할 때 압축해서 Studio Pro의 `Scripts` 폴더에 둡니다 |
| `Macros\` | 위 명령을 호출하는 사용자 매크로(Melodyne용이 들어 있으며, 다른 플러그인용은 "다른 플러그인용 매크로 만들기"로 여기에 만들어집니다) |
| `tools\` | 테스트용 스크립트(테스트 신호 만들기, 레벨 측정, 음정 측정). 배포 zip에는 들어 있지 않습니다 |
| `docs\images\` | 이 README의 화면 이미지 |
| `build.ps1` | 배포용 zip을 만듭니다. 배포 zip에는 들어 있지 않습니다 |

### 명령줄

```powershell
powershell -ExecutionPolicy Bypass -File .\ARAHelper.ps1 [options]
```

| 옵션 | 하는 일 |
|---|---|
| (없음) | Studio Pro를 자동으로 찾아 하드 링크와 바탕 화면 바로 가기를 만듭니다 |
| `-Path "D:\Apps\Studio Pro 8"` | 위치(폴더 또는 exe)를 지정합니다 |
| `-StartMenu` | 시작 메뉴 바로 가기도 만듭니다 |
| `-InstallFadeFix` | 페이드 설정 스크립트를 `Scripts` 폴더에 넣습니다 |
| `-MacroFromSong "song.song"` | 송 안의 이벤트 FX마다 매크로를 `Macros` 폴더에 만듭니다(Studio Pro 위치도 관리자 권한도 필요 없습니다) |
| `-NoLaunch` | 마지막에 "지금 실행할까요?"를 묻지 않습니다 |
| `-Language ja` | 메시지 언어(`en` / `ja` / `ko` / `id` / `fr` / `zh-TW`). 지정하지 않으면 창에서 고른 언어, 그다음 Windows 표시 언어 |
| `-Uninstall` | 만든 것(하드 링크, 바로 가기, 페이드 설정 스크립트, 언어 설정)을 휴지통으로 옮깁니다 |

- `C:\Program Files\Fender\Studio Pro 8\`과 `C:\Program Files\Fender\Studio Pro\`를 찾습니다. 없으면 폴더를 묻습니다.
- Program Files에 쓰려면 관리자 권한이 필요합니다. 권한이 없으면 확인 창이 나옵니다.

### 페이드 설정 스크립트 직접 만들기 (복사해서 붙여 넣기용)

도구를 쓰지 않고도 같은 스크립트와 매크로를 직접 만들 수 있습니다. 내용은 여기에 실은 것이 전부입니다.

1. 원하는 곳에 `FadeFix` 폴더를 만들고, 다음 세 파일을 UTF-8로 저장합니다.

   `FadeFix\VolumeAfterFx.js`
   ```js
   // Inserts an Event FX with "Process Volume after Event Effects" already ON (fadesAfterFx = true),
   // so event volume and fades are applied after Melodyne instead of before it.
   // Macro arguments: cid (plug-in class ID, default Melodyne), tail (seconds, default 0).

   // Celemony's fixed VST3 class ID for Melodyne (same on every PC)
   var kMelodyneCID = "{5653544D-6C70-676D-656C-6F64796E6520}";

   function VolumeAfterFxTask ()
   {
   	this.interfaces = [Host.Interfaces.IEditTask, Host.Interfaces.IPersistAttributes];
   	this.cid = kMelodyneCID;
   	this.tail = 0;

   	// IPersistAttributes (macro arguments)
   	this.storeValues = function (attributes)
   	{
   		attributes.setAttribute ("cid", this.cid);
   		attributes.setAttribute ("tail", this.tail);
   		return Host.Results.kResultOk;
   	}

   	this.restoreValues = function (attributes)
   	{
   		if(attributes.contains ("cid") && String (attributes.getAttribute ("cid")) != "")
   			this.cid = String (attributes.getAttribute ("cid"));
   		if(attributes.contains ("tail"))
   			this.tail = Number (attributes.getAttribute ("tail")) || 0;
   		return Host.Results.kResultOk;
   	}

   	// IEditTask
   	this.prepareEdit = function (context)
   	{
   		return Host.Results.kResultOk;
   	}

   	this.performEdit = function (context)
   	{
   		var fx = context.functions.root.createFunctions ("AudioEffectFunctions");
   		var iterator = context.iterator;
   		if(!fx || !iterator)
   			return Host.Results.kResultFailed;

   		var firstSlot = null;
   		while(!iterator.done ())
   		{
   			var audioEvent = iterator.next ();
   			var slot = fx.insertEventEffect (audioEvent, this.cid, true);
   			if(this.tail != 0)
   				fx.setEventEffectTail (audioEvent, this.tail);
   			if(!firstSlot)
   				firstSlot = slot;
   		}
   		if(firstSlot)
   			firstSlot.openEditor ();
   		return Host.Results.kResultOk;
   	}
   }

   function createInstance ()
   {
   	return new VolumeAfterFxTask;
   }
   ```

   `FadeFix\classfactory.xml`
   ```xml
   <?xml version="1.0" encoding="UTF-8"?>
   <ClassFactory>
   	<Version name="Volume after FX" version="1.0.0" vendor="CBApps"/>

   	<!-- Shows up as command "Audio | Insert Event FX (Volume after FX)" (keyboard shortcuts and macros) -->
   	<ScriptClass
   		classID="{6C1E2B7A-3F4D-4E8B-9A51-2D7C0F8E4B93}"
   		category="EditTask"
   		subCategory="AudioEdit"
   		name="Insert Event FX (Volume after FX)"
   		sourceFile="VolumeAfterFx.js"
   		functionName="createInstance">
   		<Attribute id="menuGroup" value="AudioProcess"/>
   		<Attribute id="arguments" value="..."/>
   	</ScriptClass>
   </ClassFactory>
   ```

   `FadeFix\metainfo.xml`
   ```xml
   <?xml version="1.0" encoding="UTF-8"?>
   <MetaInformation>
   	<Attribute id="Package:ID" value="cbapps.studiopro.volumeafterfx"/>
   	<Attribute id="Package:Name" value="Insert Event FX (Volume after FX)"/>
   	<Attribute id="Package:Version" value="1.0.0"/>
   </MetaInformation>
   ```

2. `FadeFix` **안의 세 파일**을 골라(폴더째가 아니라) 오른쪽 클릭 → "압축 대상" → "ZIP 파일"으로 zip을 만들고, 이름을 `cbapps.volumeafterfx.package`로 바꿉니다.
3. Studio Pro를 닫고, Studio Pro 폴더의 `Scripts` 폴더(보통 `C:\Program Files\Fender\Studio Pro 8\Scripts`)에 복사합니다. 관리자 권한을 요구하면 "계속"을 누릅니다.
4. Studio Pro를 실행하면 "Audio → Insert Event FX (Volume after FX)" 명령이 생깁니다.
5. 매크로는 다음 내용을 `Melodyne (Volume after FX).studioonemacro`라는 이름으로 저장하고, [매크로 불러오기](#매크로-불러오기)대로 불러옵니다.

   `Melodyne (Volume after FX).studioonemacro`
   ```xml
   <?xml version="1.0" encoding="UTF-8"?>
   <Macro title="Melodyne (Volume after FX)" group="Event FX" description="Insert Melodyne as Event FX with Process Volume after Event Effects ON">
   	<CommandElement category="Audio" name="Insert Event FX (Volume after FX)">
   		<CommandArgument name="cid" value="{5653544D-6C70-676D-656C-6F64796E6520}"/>
   		<CommandArgument name="tail" value="0"/>
   	</CommandElement>
   </Macro>
   ```

다른 플러그인에 쓰려면 `cid` 값을 그 플러그인의 클래스 ID로, `title`의 이름도 그 플러그인 이름으로 바꿉니다. 클래스 ID는 그 플러그인을 이벤트 FX로 넣고 송을 저장한 뒤, `.song` 파일을 복사해 확장자를 `.zip`으로 바꾸면(송은 zip입니다) 안의 `Song\mediapool.xml`에 `classID="{...}"`로 적혀 있습니다. `tail`은 이벤트 FX 테일의 초 단위 길이이며, 0이면 바꾸지 않습니다.

### ARA 런처의 작동 방식

- 테스트에서 일부 ARA 플러그인은 Studio Pro를 실행한 exe 이름에 따라 호스트를 다르게 인식했습니다. Synthesizer V Studio 2 Pro 2.3.1에서는 `Studio Pro.exe`로 실행하면 About의 "Host" 칸이 "Unknown", `Studio One.exe`로 실행하면 "Studio One"이었습니다.
- 그래서 런처는 Studio Pro 폴더에 `Studio One.exe`라는 NTFS 하드 링크를 만들어 그것을 실행합니다. 같은 파일이므로 디스크 공간을 더 쓰지 않습니다.
- 하드 링크는 링크를 만들 때의 파일을 가리킵니다. Studio Pro를 업데이트한 뒤에도 예전 파일을 가리키므로 다시 만들어야 합니다. 런처는 `fsutil hardlink list`로 같은 파일인지 확인하고, 아니면 예전 링크를 휴지통으로 옮기고 새로 만듭니다.
- 설정 폴더는 exe 이름과 관계없이 공유됩니다. 로그 파일 이름만 `Studio Pro.log` 대신 `Studio One.log`가 됩니다.

Synthesizer V에서는 다음과 같이 확인했습니다.
1. 작은 1 kHz 테스트 톤(`quiet_1k.wav`) 이벤트에 Synthesizer V의 ARA 플러그인을 이벤트 FX로 넣습니다
2. 보이스를 고르고 피아노 롤에 노트를 넣습니다
3. 내보내고, 1 kHz 그대로인지(통과) 노래로 바뀌었는지(레벨이 약 -43 dB에서 약 -23 dB로 오르고 노트 음정의 배음이 나타남) 봅니다
4. 저장하고 다시 열고, 다른 exe 이름으로도 열어 내보낸 결과를 비교합니다(모두 같음)

### 증상 B와 C가 일어나는 이유

테스트로 확인한 사실과, 거기서 끌어낸 추측을 나누어 적었습니다.

**사실 (Studio Pro 8.2.2와 Melodyne 5로 확인)**

1. 같은 트랙에서 이벤트가 겹치면, 일반 이벤트는 **위(나중) 이벤트만** 울립니다. 가려진 부분은 울리지 않습니다.
2. ARA(Melodyne)를 이벤트 FX로 넣은 이벤트는 **가려져도 울립니다**. 크로스페이드가 없으면 겹친 곳에서 두 소리가 더해집니다.
3. 가려진 부분이 울리는지는 **가려진(앞) 이벤트에 ARA가 있는지로만** 정해집니다. 위 이벤트는 관계없습니다.

   | 아래(앞) 이벤트 | 위(나중) 이벤트 | 가려진 소리 |
   |---|---|---|
   | 없음 | 없음 | 무음 |
   | 없음 | Melodyne | 무음 |
   | Melodyne | 없음 | 울림 |
   | Melodyne | Melodyne | 울림 |
   | Melodyne → 렌더 | 없음 | 무음 |
   | Pro EQ (ARA가 아닌 이벤트 FX) | 없음 | 무음 |

   트랙의 "Play overlaps"를 켜면 ARA가 없어도 가려진 부분이 울립니다(렌더한 이벤트로 확인).

4. 크로스페이드가 겹친 곳 안에서 분할하면 새로 생긴 오른쪽 이벤트에 페이드 인이 남지 않습니다. ARA 유무와 관계없이 일어나지만, 일반 이벤트는 위 이벤트만 울리므로(사실 1) 알아채지 못합니다. ARA 이벤트는 둘 다 울리므로(사실 2) 소리가 두 겹이 됩니다.
5. 같은 녹음으로 만든 두 이벤트를 정확히 겹쳐 둘 다 울리면 같은 파형이 더해져 약 +6 dB 커집니다(측정값 +5–6 dB).
6. 오프라인 내보내기와, 루프백으로 녹음한 실시간 재생은 모든 조건에서 일치했습니다.
7. "Process Volume after Event Effects"를 켜거나 꺼도 사실 1–5는 바뀌지 않았습니다.
8. 사실 1–5는 테스트 톤으로 확인했습니다.

**추측 (내부는 확인하지 않았습니다)**

ARA는 일반적으로 플러그인이 원래 오디오 파일을 직접 읽어 자신의 구간 소리를 스스로 만들어 내는 구조로 설명됩니다. 그렇다면 Studio Pro의 "가려진 부분은 재생하지 않음"이 플러그인의 출력에는 효과가 없는 이유가 설명됩니다. ARA가 아닌 Pro EQ는 가려졌으므로(사실 3의 표), 적어도 ARA 특유의 현상이라는 것은 확인했습니다.

**증상으로 이어지는 과정**

- 증상 B(두 겹): 사실 2, 4, 5가 겹친 결과.
- 증상 C(말끝이 사라짐): 사실 1과 3. Melodyne이 있는 동안 울리던 말끝이, 렌더 등으로 ARA가 빠지는 순간 가려집니다.

**도구를 만드는 분께**: 크로스페이드 없이 겹친 Melodyne 이벤트를 찾거나 크로스페이드를 붙이는 스크립트가 있으면 도움이 됩니다(이 저장소에는 아직 없습니다). 겹침의 동작이 ARA 이벤트는 "둘 다 울림", 일반 이벤트는 "위만 울림"으로 다르다는 점에 주의하세요.

### 테스트 방법

**1. 테스트 톤 만들기** (Python 3)

```powershell
python tools\make_test_tones.py <output folder>
```

| 파일 | 내용 | 용도 |
|---|---|---|
| `step_tone.wav` | 0.5초마다 음정이 바뀌는 톤(8초, -14 dBFS 일정) | 레벨 변화 보기. Melodyne이 각 노트를 따로 감지합니다 |
| `sustain_tone.wav` | 3초 동안 이어지는 A3 | 말끝을 줄이거나 늘리기 |
| `quiet_1k.wav` | 작은 1 kHz 톤(-43 dBFS) | 다른 녹음으로 겹치기. 가려진 소리가 울리는지(약 -14 dB) 가려졌는지(약 -43–-46 dB) 바로 알 수 있습니다 |

**2. Studio Pro에서 조건 만들기**

템포 120, 4/4에서는 1마디 = 2초입니다. 예를 들어 증상 C는 이렇게 재현할 수 있습니다.

1. `step_tone.wav`를 놓고 3마디에서 분할해 뒤를 지웁니다(0–4초)
2. 같은 트랙의 2.3마디(3초)에 `quiet_1k.wav`를 놓아 3–4초를 겹칩니다
3. 조건마다 내보내 비교합니다: Melodyne 없음 / 앞에만 / 뒤에만 / 둘 다 / 앞을 렌더한 뒤 / 렌더 뒤 X

**3. 내보내고 측정하기**

```powershell
python tools\levels.py mixdown.wav                # level per 20 ms; shows spans more than 1.5 dB off the median
python tools\pitch.py step_tone.wav mixdown.wav   # semitones off the source every 0.1 s (needs numpy)
```

**4. 실시간 재생도 녹음하기**

내보내기는 오프라인 처리이므로 실시간 재생과 다를 수 있습니다. 오디오 인터페이스의 루프백 입력을 녹음해 비교하세요. ASIO로 재생하면 Windows(WASAPI 루프백)로는 녹음할 수 없습니다.

```powershell
# Example: record the loopback input for 11 s (start recording, then play in Studio Pro)
ffmpeg -f dshow -i "audio=<name of your loopback input>" -t 11 -ac 1 -ar 48000 live.wav
```

**주의할 점**

- **볼륨만 바꾸는 편집으로는 구별할 수 없습니다**: Melodyne에서 노트를 6 dB 낮춰 테스트하면 "편집이 사라져 원래 레벨로 돌아갔다"와 "같은 소리가 두 겹이 되었다(+6 dB)"가 같은 숫자가 됩니다. 대신 **음정을 움직이세요**.
- **비교 대상을 두세요**: Melodyne이 없는 이벤트로도 같은 작업을 하세요. 사실 1과 2의 차이가 보입니다.
- **같은 녹음과 다른 녹음을 구분하세요**: 같은 녹음은 파형이 맞아 +6 dB가 되지만, 다른 녹음은 그렇지 않습니다.
- **원본 파일이 아니라 내보낸 결과끼리 비교하세요**: 오디오 파일을 가져오면 Studio Pro가 파일의 템포에 맞춰 이벤트를 조금 늘일 때가 있습니다(시험한 파일은 4.34초에서 약 4.5초가 되었습니다). 같은 송에서 조건만 바꿔 내보낸 결과끼리 비교하세요.
- **내보내기 폴더는 송마다 다릅니다**: 새 송은 자신의 `Mixdown` 폴더로 내보냅니다.
- **일본어 IME가 켜져 있으면 단축키가 작동하지 않습니다**: 키로 테스트할 때는 IME를 끄세요.

### 배포 파일 만들기

```powershell
powershell -ExecutionPolicy Bypass -File .\build.ps1 1.1.0
```

- `dist\1.1.0\`에 `ARA_Helper_for_Studio_Pro_1.1.0.zip`(스크립트만)과 `ARA_Helper_for_Studio_Pro_1.1.0_exe.zip`(`ARAHelper.exe` 포함)을 만듭니다. 오래된 파일이 섞이지 않도록 그 폴더가 이미 있으면 멈춥니다. 먼저 다른 곳으로 옮기세요.
- `ARAHelper.exe`는 Windows에 들어 있는 C# 컴파일러(.NET Framework 4)로 `launcher\Launcher.cs`에서 만듭니다. 따로 설치할 것은 없습니다.
- `ARAHelper.ps1`과 `ARAHelperGUI.ps1` 머리말의 버전이나 exe의 파일 버전이 지정한 버전과 다르면 멈춥니다.
- `.ps1`과 `lang\*.psd1`은 BOM이 있는 UTF-8로 저장하세요. Windows PowerShell 5.1은 BOM이 없으면 영어 이외의 문자를 잘못 읽습니다.
- 페이드 스크립트의 `.package`는 설치할 때 `FadeFix` 폴더를 압축해 만듭니다. 배포 파일에는 들어 있지 않습니다.
