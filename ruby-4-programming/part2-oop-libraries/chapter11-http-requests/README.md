# Chapter 11: HTTP 요청 — 웹과 대화하기

## 학습 목표

- HTTP 기초 (GET, POST, 상태 코드)를 이해한다
- `httpx` gem으로 API를 호출한다
- JSON 파싱 (`JSON.parse`)을 배운다
- 에러 처리 (`begin...rescue...end`)를 익힌다

## HTTP 기초

### HTTP란?

웹에서 데이터를 주고받는 **통신 규약**입니다.

### HTTP 메서드

| 메서드 | 용도 | 예시 |
|--------|------|------|
| GET | 데이터 조회 | 뉴스 목록 가져오기 |
| POST | 데이터 생성 | 회원가입, 글 작성 |
| PUT/PATCH | 데이터 수정 | 프로필 수정 |
| DELETE | 데이터 삭제 | 게시글 삭제 |

### HTTP 상태 코드

| 코드 | 의미 |
|------|------|
| 200 | 성공 |
| 201 | 생성 성공 |
| 400 | 잘못된 요청 |
| 401 | 인증 필요 |
| 404 | 찾을 수 없음 |
| 500 | 서버 에러 |

## HTTPX gem 설치

```ruby
# Gemfile
source "https://rubygems.org"
gem "httpx"
```

```bash
bundle install
```

## 기본 GET 요청

```ruby
require "httpx"
require "json"

# GET 요청
response = HTTPX.get("https://api.github.com")

puts "상태 코드: #{response.status}"
puts "헤더: #{response.headers['content-type']}"
puts "본문 길이: #{response.body.length}"
```

## JSON 파싱

대부분의 API는 JSON 형식으로 응답합니다.

```ruby
require "httpx"
require "json"

response = HTTPX.get("https://randomuser.me/api/")

if response.status == 200
  data = JSON.parse(response.body)
  user = data["results"].first

  puts "🎲 랜덤 유저 생성!"
  puts "   이름: #{user["name"]["first"]} #{user["name"]["last"]}"
  puts "   국가: #{user["location"]["country"]}"
  puts "   이메일: #{user["email"]}"
else
  puts "❌ 요청 실패: #{response.status}"
end
```

## 쿼리 파라미터

```ruby
require "httpx"
require "json"

# URL에 직접 추가
response = HTTPX.get("https://api.github.com/search/repositories?q=ruby&sort=stars")

# 또는 params 옵션 사용
response = HTTPX.get("https://api.github.com/search/repositories", params: {
  q: "ruby",
  sort: "stars",
  per_page: 5
})

data = JSON.parse(response.body)
data["items"].each do |repo|
  puts "⭐ #{repo["stargazers_count"]} - #{repo["full_name"]}"
end
```

## POST 요청

```ruby
require "httpx"
require "json"

# JSON 데이터 전송
response = HTTPX.post(
  "https://httpbin.org/post",
  json: {
    name: "Ruby",
    version: "4.0"
  }
)

data = JSON.parse(response.body)
puts data["json"]
```

## 에러 처리

```ruby
require "httpx"
require "json"

def fetch_data(url)
  response = HTTPX.get(url)

  case response.status
  when 200
    JSON.parse(response.body)
  when 404
    { error: "리소스를 찾을 수 없습니다" }
  when 401
    { error: "인증이 필요합니다" }
  else
    { error: "요청 실패: #{response.status}" }
  end
rescue HTTPX::Error => e
  { error: "네트워크 오류: #{e.message}" }
rescue JSON::ParserError
  { error: "JSON 파싱 실패" }
end

result = fetch_data("https://api.github.com/users/ruby")
if result[:error]
  puts "❌ #{result[:error]}"
else
  puts "✅ 사용자: #{result['login']}"
end
```

## 실습: 날씨 정보 가져오기

```ruby
require "httpx"
require "json"

def get_weather(city)
  # Open-Meteo API (무료, API 키 불필요)
  coords = {
    "서울" => [37.5665, 126.9780],
    "부산" => [35.1796, 129.0756],
    "제주" => [33.4996, 126.5312]
  }

  lat, lon = coords[city] || coords["서울"]
  url = "https://api.open-meteo.com/v1/forecast"

  response = HTTPX.get(url, params: {
    latitude: lat,
    longitude: lon,
    current_weather: true
  })

  if response.status == 200
    data = JSON.parse(response.body)
    weather = data["current_weather"]

    {
      city: city,
      temperature: weather["temperature"],
      windspeed: weather["windspeed"],
      time: weather["time"]
    }
  else
    { error: "날씨 정보 조회 실패" }
  end
rescue => e
  { error: e.message }
end

result = get_weather("서울")
if result[:error]
  puts "❌ #{result[:error]}"
else
  puts "🌡️ #{result[:city]} 현재 날씨"
  puts "   기온: #{result[:temperature]}°C"
  puts "   풍속: #{result[:windspeed]} km/h"
end
```

## 헤더 설정

```ruby
require "httpx"

# 인증 헤더
response = HTTPX.get(
  "https://api.github.com/user",
  headers: {
    "Authorization" => "token YOUR_TOKEN_HERE",
    "Accept" => "application/vnd.github.v3+json"
  }
)

# User-Agent 설정
response = HTTPX.get(
  "https://api.example.com",
  headers: {
    "User-Agent" => "MyRubyApp/1.0"
  }
)
```

## 타임아웃 설정

```ruby
require "httpx"

# 타임아웃 설정 (초)
client = HTTPX.with(timeout: { operation: 10 })
response = client.get("https://api.example.com")
```

## 연습 문제

### 문제 1: GitHub 사용자 정보

GitHub API에서 특정 사용자 정보를 가져와 출력하세요:
- 사용자명
- 팔로워 수
- 공개 저장소 수

### 문제 2: 환율 API

무료 환율 API를 사용해 USD → KRW 환율을 출력하세요:
- API: `https://open.er-api.com/v6/latest/USD`

### 문제 3: 에러 처리 강화

네트워크 실패, JSON 파싱 실패, 404 에러를 각각 처리하는 함수를 만드세요.

## 정리

| 개념 | 설명 |
|------|------|
| HTTPX.get | GET 요청 |
| HTTPX.post | POST 요청 |
| response.status | HTTP 상태 코드 |
| response.body | 응답 본문 |
| JSON.parse | JSON → Ruby 객체 |
| begin...rescue | 에러 처리 |

## 다음 챕터

[Chapter 12: HTML 파싱 — 웹 스크래핑의 세계](../chapter12-html-parsing/)
