# WordPress Plugin Template

워드프레스 커스텀 플러그인을 위한 최소 구성 템플릿.
GitHub Release 기반 자동 업데이트(PUC) + GitHub Actions 자동 릴리즈 + 모듈 로드 패턴 포함.

---

## 사용 방식 (한 번만)

### 1. 이 저장소를 템플릿으로 지정

GitHub에서 이 저장소의 **Settings → General → Template repository** 체크.
이후 다른 저장소에서 "Use this template" 버튼으로 바로 새 플러그인 저장소를 만들 수 있습니다.

---

## 새 플러그인 시작 절차

### 1. 이 템플릿으로 새 저장소 만들기

GitHub → 이 저장소 → **Use this template** → Create a new repository.
이름은 플러그인 슬러그와 동일하게 (예: `my-awesome-plugin`).

### 2. 로컬에 클론

```bash
git clone https://github.com/OWNER/SLUG.git
cd SLUG
```

### 3. 초기화 스크립트 실행

```bash
bash bin/init.sh
```

프롬프트에 답하면 스크립트가 자동으로:

- 모든 파일의 placeholder(`{{PLUGIN_NAME}}` 등)를 실제 값으로 치환
- 메인 PHP 파일 / include 파일들의 파일명을 슬러그·prefix 기준으로 리네임
- `bin/init.sh` 자신을 삭제
- 이 README를 플러그인 README로 교체

### 4. 첫 커밋·푸시

```bash
git add .
git commit -m "Init from template"
git push origin main
```

### 5. 첫 Release

```bash
git tag 1.0.0
git push origin 1.0.0
```

GitHub Actions가 자동으로 zip을 빌드하고 Release를 생성합니다.
진행 상황은 저장소 **Actions** 탭에서 확인.

### 6. 워드프레스에 최초 설치

생성된 Release의 `SLUG.zip` 다운로드 → 워드프레스 관리자 → 플러그인 → 새로 추가 → 플러그인 업로드.

이후 새 태그를 푸시할 때마다 워드프레스 관리자에 업데이트 알림이 뜨고 클릭 한 번으로 업데이트됩니다.

---

## 업데이트 배포 절차 (매번)

1. 코드 수정
2. 세 군데 버전을 동시에 올림:
   - 메인 PHP 파일 헤더 `Version:`
   - `XXX_VERSION` 상수
   - `readme.txt`의 `Stable tag:`
3. 커밋 & 푸시
4. 태그 생성:
   ```bash
   git tag 1.0.1
   git push origin 1.0.1
   ```
5. Actions가 자동 빌드·릴리즈 → 워드프레스 관리자에서 "지금 업데이트" 클릭

셋 중 하나라도 불일치하면 Actions가 실패하여 버전 실수를 사전에 차단합니다.

### 버전 번호 규칙 (Semantic Versioning)

- `1.0.0 → 1.0.1` — 버그 수정
- `1.0.0 → 1.1.0` — 기능 추가 (하위 호환)
- `1.0.0 → 2.0.0` — 호환성 깨지는 변경

---

## 디렉토리 구조 (초기화 후)

```
SLUG/
├── SLUG.php                          # 엔트리 (싱글톤, PUC 초기화, 모듈 로드)
├── readme.txt                        # WP 표준 readme
├── includes/
│   ├── class-PREFIX-plugin.php       # 부트스트랩 클래스 (모듈 배열)
│   └── class-PREFIX-example.php      # 예시 모듈 (삭제/교체)
├── assets/
│   ├── admin/{admin.css, admin.js}
│   └── frontend/{frontend.css, frontend.js}
├── languages/                        # .pot / .mo
├── plugin-update-checker/            # PUC v5.6 (커밋됨)
└── .github/workflows/release.yml     # 자동 릴리즈 파이프라인
```

---

## 새 모듈 추가 방법

1. `includes/class-PREFIX-mymodule.php` 생성 — static 메서드로 hook 등록
2. `includes/class-PREFIX-plugin.php`의 `$modules` 배열에 파일명 추가
3. 끝

---

## 라이선스

GPLv2 or later.
