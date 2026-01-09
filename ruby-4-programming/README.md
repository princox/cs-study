# Ruby 4.0 프로그래밍 입문

> **"재미있게 배우는 진짜 코딩"**

Rails 학습 전 단계의 완전 초심자를 위한 Ruby 4.0 학습 커리큘럼입니다.

## 학습 철학

"문법 암기 → 지루함 → 포기"의 악순환을 끊고, 매 챕터마다 **"와, 이게 되네!"** 순간을 경험합니다.

## 커리큘럼 구조

```
ruby-4-programming/
├── part1-basics/           # 기초 문법 & 로직 (3주)
│   ├── chapter01-06/       # 챕터별 학습자료
│   └── project-roguelike-game/  # 텍스트 로그라이크 게임
│
├── part2-oop-libraries/    # OOP & 외부 라이브러리 (3주)
│   ├── chapter07-13/       # 챕터별 학습자료
│   └── project-info-collector/  # 실시간 정보 수집기
│
├── part3-gui-system/       # GUI & 시스템 제어 (2주)
│   ├── chapter14-17/       # 챕터별 학습자료
│   └── project-desktop-cleaner/ # 스마트 데스크탑 클리너
│
└── appendix/               # 부록 (로드맵, Ruby 4.0 기능 정리)
```

## Part별 개요

| Part | 주제 | 핵심 프로젝트 | 소요 시간 |
|------|------|-------------|----------|
| **Part 1** | 기초 문법 & 로직 | 텍스트 로그라이크 게임 | 3주 |
| **Part 2** | OOP & 외부 라이브러리 | 나만의 실시간 정보 수집기 | 3주 |
| **Part 3** | GUI & 시스템 제어 | 스마트 데스크탑 클리너 | 2주 |

## 학습 로드맵

```
Week 1-3: Part 1 (기초 문법)
├─ Ch 1-3: Ruby 설치, 변수, 조건문
├─ Ch 4-6: 반복문, 배열/해시, 메서드
└─ 프로젝트: 텍스트 로그라이크 게임

Week 4-6: Part 2 (OOP & 라이브러리)
├─ Ch 7-9: VS Code, 클래스, 상속/모듈
├─ Ch 10-13: Bundler, HTTP, 파싱, Pattern Matching
└─ 프로젝트: 실시간 정보 수집기

Week 7-8: Part 3 (GUI & 시스템)
├─ Ch 14-16: File I/O, 예외 처리, GUI
├─ Ch 17: 앱 통합 및 마무리
└─ 프로젝트: 스마트 데스크탑 클리너
```

## Ruby 4.0 새 기능 활용

| 기능 | 설명 | 사용 챕터 |
|------|------|----------|
| `Set` 기본 내장 | `require 'set'` 불필요 | Ch 2 |
| 줄 시작 논리 연산자 | `&&`, `\|\|` 줄바꿈 후 사용 | Ch 3 |
| `instance_variables_to_inspect` | inspect 출력 커스터마이징 | Ch 8 |
| Bundler 4 기본 번들 | 별도 설치 불필요 | Ch 10 |
| Pattern Matching 완전 지원 | `case...in` 구문 | Ch 3, 13 |
| Numbered Parameters | `_1`, `_2` 등 | Ch 4, 5 |

## 시작하기

### 1. Ruby 4.0 설치

```bash
# rbenv 사용 시
rbenv install 4.0.0
rbenv global 4.0.0

# 설치 확인
ruby --version
```

### 2. 학습 시작

1. `part1-basics/chapter01-installation-irb/` 폴더로 이동
2. `README.md` 파일 읽기
3. 예제 코드 실행해보기

## 다음 단계

이 과정을 완료한 후:

1. **Ruby 심화**: 메타프로그래밍, 블록/Proc/Lambda 심화
2. **Rails 입문**: MVC 패턴, ActiveRecord, RESTful API
3. **실전 프로젝트**: 개인 블로그, API 서버, 자동화 도구

---

*Ruby 4.0 기준 | 2026년 1월*
