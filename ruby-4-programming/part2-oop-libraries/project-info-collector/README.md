# Part 2 메인 프로젝트: 나만의 비서 - 실시간 정보 수집기

## 프로젝트 개요

여러 웹 소스에서 실시간 정보를 수집하여 **터미널 대시보드**로 보여주는 CLI 앱입니다.

Part 2에서 배운 모든 개념을 통합합니다:
- 클래스로 코드 구조화 (OOP)
- 모듈로 공통 기능 분리
- Bundler로 외부 gem 관리
- HTTP 요청으로 API 호출
- Pattern Matching으로 응답 처리

## 구현 기능

1. **날씨 정보**: 현재 위치 기온/풍속/날씨 상태
2. **환율 정보**: USD/KRW, JPY/KRW 실시간 환율
3. **깔끔한 출력**: 색상으로 정리된 터미널 UI
4. **도시 변경**: 서울, 부산, 제주 등 선택 가능

## 파일 구조

```
project-info-collector/
├── README.md
├── Gemfile
├── main.rb
└── lib/
    ├── collector.rb
    ├── sources/
    │   ├── weather.rb
    │   └── exchange.rb
    └── formatters/
        └── terminal.rb
```

## 설치 및 실행

```bash
cd project-info-collector
bundle install
bundle exec ruby main.rb
```

## 실행 화면 예시

```
╔══════════════════════════════════════════╗
║     🤖 나만의 비서 - 실시간 정보 수집기      ║
╚══════════════════════════════════════════╝

🌤️ 날씨 정보
   ☀️ 맑음
   기온: 15.3°C
   풍속: 12.5 km/h

💱 환율 정보
   1 USD = 1,320.50원
   100 JPY = 880.25원
   1 EUR = 1,425.30원

마지막 업데이트: 2026-01-09 15:30:45

무엇을 할까요?
❯ 새로고침
  도시 변경
  종료
```

## 학습 포인트

### 1. OOP 구조

```ruby
# 기본 수집기 클래스
class InfoCollector::Base
  def fetch
    raise NotImplementedError
  end
end

# 날씨 수집기 (상속)
class InfoCollector::Weather < Base
  def fetch
    # API 호출 및 처리
  end
end
```

### 2. 모듈 네임스페이스

```ruby
module InfoCollector
  class Weather < Base
    # ...
  end

  class Exchange < Base
    # ...
  end
end
```

### 3. Pattern Matching 활용

```ruby
case data
in { current_weather: { temperature:, windspeed:, weathercode: } }
  # 성공 처리
in { error: message }
  # 에러 처리
else
  { error: "파싱 실패" }
end
```

### 4. Bundler & Gems

```ruby
# Gemfile
gem "httpx"
gem "tty-prompt"
gem "pastel"
```

## 사용된 API

| 서비스 | URL | 용도 |
|--------|-----|------|
| Open-Meteo | api.open-meteo.com | 날씨 정보 (무료, 키 불필요) |
| ExchangeRate-API | open.er-api.com | 환율 정보 (무료) |

## 확장 아이디어

1. **뉴스 헤드라인**: RSS 피드 파싱 추가
2. **대기질 정보**: 미세먼지 API 연동
3. **일정 알림**: Google Calendar API
4. **주식 정보**: 주가 API 연동
5. **자동 새로고침**: 타이머로 주기적 업데이트

## 다음 단계

Part 3에서는 **GUI**를 추가하여 데스크탑 앱으로 발전시킵니다!
