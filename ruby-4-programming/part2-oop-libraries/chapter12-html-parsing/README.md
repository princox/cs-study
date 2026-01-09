# Chapter 12: HTML 파싱 — 웹 스크래핑의 세계

## 학습 목표

- HTML 구조 (태그, 속성, 중첩)를 이해한다
- `nokogiri` gem으로 HTML을 파싱한다
- CSS 선택자로 원하는 데이터를 추출한다
- 웹 스크래핑 윤리와 `robots.txt`를 알아본다

## HTML 기초

### HTML 구조

```html
<html>
  <head>
    <title>페이지 제목</title>
  </head>
  <body>
    <h1 class="title">제목</h1>
    <div id="content">
      <p>문단 1</p>
      <p>문단 2</p>
      <a href="https://example.com">링크</a>
    </div>
  </body>
</html>
```

### 주요 개념

| 개념 | 설명 | 예시 |
|------|------|------|
| 태그 | HTML 요소 | `<p>`, `<div>`, `<a>` |
| 속성 | 태그의 추가 정보 | `class="title"`, `href="..."` |
| ID | 고유 식별자 | `id="content"` |
| Class | 그룹 식별자 | `class="item"` |

## Nokogiri 설치

```ruby
# Gemfile
source "https://rubygems.org"
gem "nokogiri"
gem "httpx"
```

```bash
bundle install
```

## 기본 사용법

```ruby
require "nokogiri"

html = <<-HTML
<html>
  <body>
    <h1>제목</h1>
    <p class="content">내용입니다.</p>
    <a href="https://ruby-lang.org">Ruby 공식</a>
  </body>
</html>
HTML

doc = Nokogiri::HTML(html)

# 태그로 선택
puts doc.at_css("h1").text  # => 제목

# 클래스로 선택
puts doc.at_css(".content").text  # => 내용입니다.

# 링크 추출
link = doc.at_css("a")
puts link.text            # => Ruby 공식
puts link["href"]         # => https://ruby-lang.org
```

## CSS 선택자

| 선택자 | 의미 | 예시 |
|--------|------|------|
| `tag` | 태그명 | `p`, `div`, `a` |
| `.class` | 클래스 | `.title`, `.item` |
| `#id` | ID | `#content`, `#main` |
| `tag.class` | 태그 + 클래스 | `p.highlight` |
| `parent child` | 자식 요소 | `div p` |
| `tag[attr]` | 속성 있음 | `a[href]` |
| `tag[attr="val"]` | 속성 값 | `a[href="..."]` |

## 단일 vs 다중 선택

```ruby
# at_css: 첫 번째 요소만 (단일)
first_p = doc.at_css("p")

# css: 모든 요소 (배열)
all_p = doc.css("p")
all_p.each { |p| puts p.text }
```

## 웹 페이지 스크래핑

```ruby
require "httpx"
require "nokogiri"

# Ruby 공식 뉴스 페이지 스크래핑
response = HTTPX.get("https://www.ruby-lang.org/en/news/")
doc = Nokogiri::HTML(response.body)

puts "📰 Ruby 최신 뉴스"
puts "=" * 50

doc.css(".post-title").first(5).each do |title|
  link = title.at_css("a")
  puts "• #{link.text.strip}"
  puts "  https://www.ruby-lang.org#{link['href']}"
  puts
end
```

## 실습: 환율 정보 조회

API가 아닌 JSON 응답으로 환율 정보 가져오기:

```ruby
require "httpx"
require "json"

def get_exchange_rate
  response = HTTPX.get("https://open.er-api.com/v6/latest/USD")
  data = JSON.parse(response.body)
  rates = data["rates"]

  puts "💱 환율 정보 (USD 기준)"
  puts "   KRW: #{rates['KRW'].round(2)}원"
  puts "   JPY: #{rates['JPY'].round(2)}엔"
  puts "   EUR: #{rates['EUR'].round(4)}유로"
  puts "   업데이트: #{data['time_last_update_utc']}"
end

get_exchange_rate
```

## 테이블 데이터 추출

```ruby
require "nokogiri"

html = <<-HTML
<table>
  <tr>
    <th>이름</th>
    <th>레벨</th>
    <th>HP</th>
  </tr>
  <tr>
    <td>용사</td>
    <td>10</td>
    <td>150</td>
  </tr>
  <tr>
    <td>마법사</td>
    <td>8</td>
    <td>80</td>
  </tr>
</table>
HTML

doc = Nokogiri::HTML(html)

# 헤더 추출
headers = doc.css("th").map(&:text)
puts "헤더: #{headers.join(', ')}"

# 데이터 추출
doc.css("tr")[1..].each do |row|
  data = row.css("td").map(&:text)
  puts "데이터: #{data.join(', ')}"
end
```

## 웹 스크래핑 윤리

### robots.txt 확인

웹사이트의 `robots.txt`를 확인하여 스크래핑 허용 여부를 파악:

```
https://example.com/robots.txt
```

### 좋은 관행

1. **robots.txt 준수** - 금지된 경로 스크래핑 금지
2. **요청 간격 두기** - 서버에 부담 주지 않기
3. **User-Agent 명시** - 봇임을 알리기
4. **캐싱 활용** - 같은 요청 반복 최소화
5. **이용약관 확인** - 법적 문제 방지

```ruby
# 요청 간격 예시
urls.each do |url|
  response = HTTPX.get(url)
  # 처리...
  sleep 1  # 1초 대기
end
```

## 에러 처리

```ruby
require "httpx"
require "nokogiri"

def scrape_safely(url)
  response = HTTPX.get(url)

  unless response.status == 200
    return { error: "HTTP #{response.status}" }
  end

  doc = Nokogiri::HTML(response.body)

  # 데이터 추출
  title = doc.at_css("title")&.text || "제목 없음"
  { title: title }

rescue HTTPX::Error => e
  { error: "네트워크 오류: #{e.message}" }
rescue Nokogiri::SyntaxError => e
  { error: "HTML 파싱 오류: #{e.message}" }
end
```

## 연습 문제

### 문제 1: 뉴스 스크래핑

원하는 뉴스 사이트에서:
- 기사 제목 5개 추출
- 각 기사의 링크 추출

### 문제 2: 날씨 페이지

기상청 또는 날씨 사이트에서:
- 현재 기온 추출
- 날씨 상태 추출

### 문제 3: 데이터 구조화

스크래핑한 데이터를 해시 배열로 구조화하세요.

## 정리

| 개념 | 설명 |
|------|------|
| Nokogiri::HTML | HTML 파싱 |
| at_css | 단일 요소 선택 |
| css | 다중 요소 선택 |
| .text | 텍스트 내용 |
| ["attr"] | 속성 값 |
| robots.txt | 스크래핑 정책 |

## 다음 챕터

[Chapter 13: Pattern Matching — 데이터를 우아하게 다루기](../chapter13-pattern-matching/)
