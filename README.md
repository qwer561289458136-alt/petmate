# PetMate (펫메이트)

PetMate 로봇을 만들며 쓴 코드, 설정, 문서, 지도, 작은 기록을 모아 두었어요.
**2026-12-15**에 PC와 로봇의 라즈베리파이 5에서 모았어요.

GitHub 웹에서는 한 번에 올릴 수 있는 크기가 정해져 있어요. 그래서 폴더를 10MB보다 작은 **zip 12개**로 나눠 올렸어요.

## 푸는 법

1. zip 12개를 모두 받아요. 위쪽 초록색 **Code → Download ZIP**을 누르면 한 번에 받을 수 있어요.
2. 12개를 한 폴더에 두고 모두 **여기에 압축 풀기**를 해요.
   - zip 안의 경로는 모두 `pc/…` 또는 `pi/…`로 시작하고, zip끼리 겹치는 파일이 없어요.
   - 그래서 다 풀면 아래처럼 원래 폴더 구조로 합쳐져요.

```
pc/            PC의 Desktop\petmate 폴더
pi/home_rbrv/  로봇 파이의 /home/rbrv 폴더
pi/system/     로봇 파이의 시스템 설정 중 PetMate 관련 파일
```

## zip별 내용

| zip | 들어 있는 것 |
|---|---|
| `petmate_01_pc_firmware.zip` | `pc/firmware` — ESP32-C3(XIAO) 비상정지 리모컨, 수신기, 문 센서 스케치. 공용 헤더, 시험 코드, 도구, 시험 기록, 보고서도 들어 있어요 |
| `petmate_02_pc_nav_tools.zip` | `pc/nav`(자율주행, 웹 화면, 도킹), `pc/pi5_fixes`(파이 설정·점검 스크립트), `pc/case_screen`, `pc/wrist_cam`, `pc/archive`, `pc/CLAUDE.md`, `pc/pm.sh` 등 |
| `petmate_03_pc_ai_cctv.zip` | `pc/AI_CCTV_1117_PC` — AI CCTV 시험대 코드와 보고 |
| `petmate_04_pc_reports_part1~5.zip` | `pc/share_1117` ~ `pc/share_1207` — 날짜별 보고서, 기록, 그림(날짜순으로 나눔) |
| `petmate_05_pi_code_part1.zip` | 파이 `/home/rbrv`의 코드와 설정 — `lidar_ws`(src, web, backup), `mirobot`, `mirobot-taro`, `mirobot_web_gui`, `ros2_ws`, `petmate_bundle`, `petmate_il_1130`, `wrist_cam`, `hotspot_follow`, `base_test`, `models`, 실행 스크립트, launch, yaml 파일 |
| `petmate_05_pi_code_part2.zip` | `wrist_cam` 사진 일부, `ydlidar_ros2_ws/src`, `pi/system` — 부팅 설정(config.txt와 이전 판), udev 규칙, systemd 서비스, `petmate_screen.py`, sudoers 규칙 |
| `petmate_06_pi_maps.zip` | 파이 `maps` — SLAM 지도(pgm, yaml, posegraph, data), autosave와 backup 포함 |
| `petmate_07_pi_powerlog.zip` | 파이 `powerlog` — 전원, 배터리, 릴레이 기록 |

## 넣지 않은 것

| 종류 | 예시 | 이유 |
|---|---|---|
| 큰 기록 | ROS bag(`.mcap`), 화면 녹화 | 크기 제한 |
| 다시 만들 수 있는 것 | `build`, `install`, `log`, `.elf`, `.bin`, `.map`, `venv`, `__pycache__` | 소스로 다시 빌드하면 돼요 |
| 이전 백업과 묶음 파일 | `backup_pi_*`, `.zip`, `.tgz` | 내용이 위 파일들과 겹쳐요 |
| 밖에서 받은 소스 | mediapipe, libcamera, rpicam-apps, kmsxx, LCD-show-ubuntu, YDLidar-SDK, pipower5, pm_auto | 원래 저장소에서 다시 받으면 돼요 |
| 보안·개인 정보 | SSH 키, 인증서(`webgui_certs`), 로그인 정보(`.claude`, `.config`, `.cloudflared`, `.gnupg` 등), 셸 기록, 와이파이 설정(netplan) | 공개 저장소예요 |
| 사람이 나온 사진, 화면 캡처 | `nlf_test_clip1`, `nlf_test_clip2`, `Pictures`, `Videos` | 공개 저장소예요 |
| 설치 파일 | `Downloads` | 받은 프로그램이에요 |

## 가린 것

공개 저장소라서 문서와 기록 속 아래 값을 바꿔 적었어요.

| 원래 값 | 바꾼 표시 |
|---|---|
| 사람 이름이 들어간 휴대폰 핫스팟 이름 | `[핫스팟 이름]` |
| 집 와이파이 이름 | `[와이파이 이름]` |
| 공유기와 다른 기기의 MAC 주소 | `[MAC 가림]` |
| 계정 이름 | `[계정 가림]` |
| tailscale 주소 | `[tailscale 주소]` |
| 공인 IPv6 주소 | `[IPv6 가림]` |

- 사진 속 EXIF 정보(촬영 위치 등)도 지웠어요.
- 우리 보드(ESP32, 라즈베리파이)의 MAC 주소는 그대로 두었어요.
- `hotspot_follow.sh`의 기본 핫스팟 이름도 `[핫스팟 이름]`으로 바뀌었어요. 쓸 때는 `HOTSPOT_CONN` 환경변수로 연결 이름을 정해 주세요.

## 모은 곳

- **PC**: `Desktop\petmate`
- **로봇 파이**: Raspberry Pi 5, Ubuntu 24.04, ROS 2
  - `/home/rbrv`
  - 시스템 설정 중 PetMate 관련 파일
  - 같은 날 만든 전체 백업에서 골라 냈어요.
