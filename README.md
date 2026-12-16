# PetMate (펫메이트)

PetMate 로봇을 만들며 쓴 코드, 설정, 문서, 지도, 기록을 모아 두었어요.
PC와 로봇의 라즈베리파이 5에서 모았어요.

- **1차 (2026-12-15)**: 코드, 설정, 문서, 지도, 작은 기록 — zip 12개
- **2차 (2026-12-16)**: 나머지 — ROS bag, ROS 로그, 빌드 결과, 밖에서 받은 소스, 예전 SD카드 백업, 이전 백업과 묶음 파일 — zip 34개와 조각 19개

GitHub 웹에서는 한 번에 올릴 수 있는 크기가 정해져 있어요. 그래서 모두 10MB보다 작은 파일로 나눠 올렸어요.

## 푸는 법

1. 위쪽 초록색 **Code → Download ZIP**으로 전부 받아서 한 폴더에 풀어요.
   - Windows는 경로가 길어서 `C:\pm`처럼 짧은 폴더에 푸는 게 좋아요.
2. 쪼갠 zip을 합쳐요. (`petmate_08_pi_bags.zip.001` ~ `.019` → `petmate_08_pi_bags.zip`)
   - Windows: 그 폴더에서 PowerShell을 열고 `powershell -ExecutionPolicy Bypass -File .\join_parts.ps1`
   - 리눅스·맥: `sh join_parts.sh`
   - 끝에 `OK`가 나오면 잘 합쳐진 거예요.
3. 모든 `petmate_*.zip`을 같은 폴더에 **여기에 압축 풀기**를 해요.
   - zip 안의 경로는 모두 `pc/…` 또는 `pi/…`로 시작하고, zip끼리 겹치는 파일이 없어요.
   - 그래서 다 풀면 아래처럼 원래 폴더 구조로 합쳐져요.
4. (필요할 때) 같은 내용이라 한 번만 올린 파일 18,692개를 원래 자리에 다시 만들어요.
   - Windows: `powershell -ExecutionPolicy Bypass -File .\restore_same_files.ps1`
   - 리눅스·맥: `sh restore_same_files.sh`
5. (필요할 때, 리눅스에서) 링크(symlink) 161개를 다시 만들어요: `sh make_symlinks.sh`

```
pc/                PC의 Desktop\petmate 폴더
pi/home_rbrv/      로봇 파이의 /home/rbrv 폴더
pi/system/         로봇 파이의 시스템 설정 중 PetMate 관련 파일
pi/old_sd_backup/  예전 SD카드 백업 중 /home/rbrv와 PetMate 관련 시스템 파일
```

- 폴더 안에 있던 묶음 파일(`.zip`, `.tgz`, `.tar.gz`)은 풀어서 `이름.zip.unzipped/` 같은 폴더에 넣었어요.

## zip별 내용

### 1차 (2026-12-15)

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

### 2차 (2026-12-16)

| 파일 | 들어 있는 것 |
|---|---|
| `petmate_08_pi_bags.zip.001` ~ `.019` | 파이 `bags` — ROS bag(`.mcap`) 8개(1개는 빈 파일)와 `metadata.yaml`. 라이다(LaserScan), 오도메트리, IMU, TF, 속도 명령, 지도가 들어 있어요. 카메라 영상은 없어요. 하나로는 너무 큰 ROS 로그 1개(`.ros/log/rf2o_laser_odometry_node_…log`, 75MB)도 여기 넣었어요 |
| `petmate_09_pi_ros_logs_part1~9.zip` | 파이 `.ros/log` — ROS 2 실행 기록 |
| `petmate_10_pi_builds_part1~3.zip` | 파이의 빌드 결과 — `build`, `install`, `log`, `venv`, `__pycache__` (`petmate_il_1130`, `mirobot`, `lidar_ws`, `ros2_ws`, `ydlidar_ros2_ws` 등) |
| `petmate_11_pi_vendor_part1~10.zip` | 파이에 받아 둔 밖의 소스 — mediapipe, libcamera, YDLidar-SDK, kmsxx, rpicam-apps, LCD-show-ubuntu, pipower5, pm_auto |
| `petmate_12_pi_etc.zip` | 파이의 나머지 — 묶음 파일을 푼 것(`petmate_q_1109.tgz`, `pi_1114.zip`, `petmate_20260903.tar.gz`), `Downloads`, `.rviz2`, 셸 설정(`.bashrc`, `.bash_aliases`, `.profile`, `.tmux.conf`) |
| `petmate_13_pi_old_sd.zip` | 예전 SD카드 백업 — `/home/rbrv`, 부팅 설정, udev 규칙, systemd 서비스, sudoers, `/usr/local/bin` 스크립트 |
| `petmate_14_pc_backups.zip` | PC에 있던 파이 백업 — `backup_pi_ssd_1121`, `backup_pi_code_20261122_1749` |
| `petmate_15_pc_builds_part1~7.zip` | PC의 빌드 결과 — 펌웨어 `build`(`.elf`, `.bin`, `.map`), `__pycache__` |
| `petmate_16_pc_bundles_part1~2.zip` | PC에 있던 묶음 파일(`.zip`, `.tgz`)을 푼 것 |

### 도움 파일

| 파일 | 하는 일 |
|---|---|
| `join_parts.ps1`, `join_parts.sh` | 쪼갠 zip을 합치고 SHA-256을 확인해요 |
| `split_zips.sha256` | 합친 zip의 SHA-256 |
| `same_files.tsv` | 같은 내용이라 한 번만 올린 파일 목록 (원래 자리, 올린 자리) |
| `restore_same_files.ps1`, `restore_same_files.sh` | 위 목록대로 파일을 다시 만들어요 |
| `symlinks.tsv` | 링크 목록 (자리, 가리키는 곳) |
| `make_symlinks.sh` | 위 목록대로 링크를 다시 만들어요 |

## 넣지 않은 것

| 종류 | 예시 | 이유 |
|---|---|---|
| 보안·개인 정보 | SSH 키, 인증서와 비밀키(`webgui_certs`, libcamera 서명 키), 로그인·앱 설정(`.claude`, `.config`, `.cloudflared`, `.gnupg`, `.ssh` 등 숨김 폴더), 셸 기록, `.gitconfig`, 와이파이 설정(netplan, NetworkManager), 빌드 환경 기록(`*.env`) | 공개 저장소예요 |
| git 기록 | `.git` 폴더, 빈 저장소 `RBRV_2026` | 지난 기록에 비밀값이 남아 있을 수 있어요 |
| 사람이 나온 사진, 화면 캡처, 화면 녹화 | `nlf_test_clip1`, `nlf_test_clip2`, `Pictures`, `Videos` | 공개 저장소예요 |
| 설치한 프로그램과 캐시 | `snap`, VNC 설치 파일(`.deb`), `.cache`, `.local`, `.vscode-server`, `/opt`, `/usr/local` | 다시 받으면 돼요 |
| 예전 SD카드의 운영체제 | `/usr`, `/var`, `/etc` 대부분, swapfile | PetMate와 상관없는 OS 파일이에요 |
| pip 안의 `.pyc` 5개 | | 다른 사람 이메일 주소가 들어 있어요 |

## 가린 것

공개 저장소라서 문서와 기록 속 아래 값을 바꿔 적었어요. 1차와 2차 모두 같은 규칙이에요.

| 원래 값 | 바꾼 표시 |
|---|---|
| 사람 이름이 들어간 휴대폰 핫스팟 이름 | `[핫스팟 이름]` |
| 집이나 머문 곳의 와이파이 이름 | `[와이파이 이름]` |
| 공유기와 다른 기기의 MAC 주소 | `[MAC 가림]` |
| 계정 이름 | `[계정 가림]` |
| 개인 이메일 주소 | `[이메일 가림]` |
| tailscale 주소 | `[tailscale 주소]` |
| tailscale 네트워크 이름 | `tailXXXXXX` |
| 공인 IPv6 주소 | `[IPv6 가림]` |

- 사진 속 EXIF 정보(촬영 위치 등)도 지웠어요.
- 우리 보드(ESP32, 라즈베리파이)의 MAC 주소는 그대로 두었어요.
- `hotspot_follow.sh`의 기본 핫스팟 이름도 `[핫스팟 이름]`으로 바뀌었어요. 쓸 때는 `HOTSPOT_CONN` 환경변수로 연결 이름을 정해 주세요.

## 모은 곳

- **PC**: `Desktop\petmate`
- **로봇 파이**: Raspberry Pi 5, Ubuntu 24.04, ROS 2
  - `/home/rbrv`
  - 시스템 설정 중 PetMate 관련 파일
  - 예전 SD카드 백업
  - 2026-12-15에 만든 전체 백업에서 골라 냈어요.
