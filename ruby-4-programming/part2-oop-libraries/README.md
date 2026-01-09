# Part 2: 외부 세계와 연결 - 라이브러리와 OOP

**목표:**

- **객체지향 프로그래밍(OOP)**의 핵심 개념을 실습을 통해 체득한다.
- **Bundler**와 **Gem** 생태계를 활용하여 외부 라이브러리를 사용한다.
- HTTP 요청과 웹 데이터 파싱을 이해하고 **실시간 정보 수집기**를 만든다.

## 챕터 구성

| 챕터 | 주제 | 핵심 개념 |
|------|------|----------|
| Chapter 7 | VS Code 셋업과 파일 기반 개발 | .rb 파일, require_relative |
| Chapter 8 | 클래스와 객체 | class, initialize, attr_* |
| Chapter 9 | 상속과 모듈 | 상속, 믹스인, include/extend |
| Chapter 10 | Bundler와 Gem | Gemfile, bundle install |
| Chapter 11 | HTTP 요청 | httpx, JSON 파싱 |
| Chapter 12 | HTML 파싱 | nokogiri, CSS 선택자 |
| Chapter 13 | Pattern Matching | case...in, 구조 분해 |

## 메인 프로젝트: 나만의 비서 - 실시간 정보 수집기

`project-info-collector/` 폴더에서 Part 2에서 배운 모든 개념을 통합한 CLI 앱을 만듭니다.

### 구현 기능

1. **날씨 정보**: 현재 위치 기온/습도/풍속
2. **환율 정보**: USD/KRW, JPY/KRW 실시간 환율
3. **뉴스 헤드라인**: Ruby/개발 관련 최신 소식
4. **깔끔한 출력**: 색상과 박스로 정리된 터미널 UI

## 학습 순서

```
chapter07 → chapter08 → chapter09 → chapter10 → chapter11 → chapter12 → chapter13 → project
```

## 소요 시간

약 **3주** (하루 1-2시간 기준)
