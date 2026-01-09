# Chapter 10: Bundler와 Gem — Ruby의 보물 창고

## 학습 목표

- Gem이란 무엇인지 이해한다
- Bundler 설치와 `Gemfile` 작성법을 배운다
- `bundle install`과 `bundle exec`를 사용한다
- 유용한 Gem을 탐색한다 (rubygems.org)
- Ruby 4.0의 Bundler 4 기본 번들을 활용한다

## Gem이란?

Gem은 Ruby의 **패키지(라이브러리)** 시스템입니다.

```bash
# gem 설치
gem install colorize

# 설치된 gem 목록
gem list

# gem 삭제
gem uninstall colorize
```

## 인기 있는 Gem들

| Gem | 용도 |
|-----|------|
| rails | 웹 프레임워크 |
| nokogiri | HTML/XML 파싱 |
| httpx | HTTP 클라이언트 |
| rspec | 테스트 프레임워크 |
| pry | 강력한 REPL/디버거 |
| tty-prompt | 대화형 CLI |

## Bundler란?

Bundler는 프로젝트의 gem 의존성을 관리하는 도구입니다.

### Ruby 4.0에서는 기본 포함!

```bash
# Ruby 4.0 이전에는 설치 필요
gem install bundler

# Ruby 4.0에서는 이미 포함됨!
bundle --version
```

## Gemfile 작성

프로젝트 루트에 `Gemfile` 생성:

```ruby
# Gemfile
source "https://rubygems.org"

ruby "~> 4.0"

gem "httpx"         # HTTP 클라이언트
gem "nokogiri"      # HTML 파싱
gem "tty-prompt"    # 대화형 CLI
gem "colorize"      # 터미널 색상
```

### 버전 지정

```ruby
gem "rails", "7.0.0"        # 정확한 버전
gem "nokogiri", ">= 1.14"   # 1.14 이상
gem "httpx", "~> 1.0"       # 1.x 버전 (1.0 이상, 2.0 미만)
```

### 그룹 지정

```ruby
# 개발 환경에서만
group :development do
  gem "pry"
  gem "rubocop"
end

# 테스트 환경에서만
group :test do
  gem "rspec"
end
```

## bundle 명령어

### bundle install

Gemfile에 명시된 gem들을 설치합니다:

```bash
bundle install

# 또는 간단히
bundle
```

설치 후 `Gemfile.lock` 파일이 생성됩니다.

### bundle exec

Bundler로 관리되는 gem을 실행합니다:

```bash
# 권장: bundle exec 사용
bundle exec ruby my_script.rb
bundle exec irb

# 또는 Gemfile에서 gem을 require
```

### 기타 명령어

```bash
bundle update          # gem 버전 업데이트
bundle outdated        # 업데이트 가능한 gem 확인
bundle show gem_name   # gem 설치 경로 확인
bundle info gem_name   # gem 정보 확인
```

## 프로젝트 구조 예시

```
my_project/
├── Gemfile           # gem 의존성 정의
├── Gemfile.lock      # 정확한 버전 기록 (자동 생성)
├── main.rb
└── lib/
    └── ...
```

## 실습: 대화형 CLI 만들기

### 1. 프로젝트 생성

```bash
mkdir cli_app
cd cli_app
```

### 2. Gemfile 작성

```ruby
# Gemfile
source "https://rubygems.org"

ruby "~> 4.0"

gem "tty-prompt"
gem "pastel"
```

### 3. gem 설치

```bash
bundle install
```

### 4. 코드 작성

```ruby
# main.rb
require "tty-prompt"
require "pastel"

prompt = TTY::Prompt.new
pastel = Pastel.new

puts pastel.bold.cyan("🎮 미니 게임 메뉴")
puts

choice = prompt.select("무엇을 할까요?") do |menu|
  menu.choice "던전 탐험", :explore
  menu.choice "상점 방문", :shop
  menu.choice "상태 확인", :status
  menu.choice "게임 종료", :quit
end

case choice
when :explore
  puts pastel.green("던전으로 이동합니다...")
when :shop
  puts pastel.yellow("상점에 입장합니다...")
when :status
  puts pastel.blue("현재 상태를 표시합니다...")
when :quit
  puts pastel.red("안녕히 가세요!")
end
```

### 5. 실행

```bash
bundle exec ruby main.rb
```

## rubygems.org 탐색

[rubygems.org](https://rubygems.org/)에서 gem을 검색할 수 있습니다.

### gem 평가 기준

1. **다운로드 수** - 인기도
2. **최근 업데이트** - 유지보수 상태
3. **의존성 수** - 복잡도
4. **GitHub 스타** - 커뮤니티 관심

## 유용한 CLI gem 모음

```ruby
# Gemfile 예시
source "https://rubygems.org"

# HTTP & 파싱
gem "httpx"           # HTTP 클라이언트
gem "nokogiri"        # HTML/XML 파싱

# CLI UI
gem "tty-prompt"      # 대화형 입력
gem "tty-box"         # 박스 그리기
gem "tty-table"       # 테이블 출력
gem "tty-spinner"     # 로딩 스피너
gem "tty-progressbar" # 진행 바
gem "pastel"          # 터미널 색상

# 유틸리티
gem "dotenv"          # 환경변수 관리
gem "chronic"         # 자연어 날짜 파싱
```

## 연습 문제

### 문제 1: 첫 Bundler 프로젝트

1. 새 폴더 생성
2. Gemfile에 `colorize` gem 추가
3. 색상이 있는 "Hello, Ruby!" 출력

### 문제 2: 대화형 퀴즈

tty-prompt를 사용해 간단한 퀴즈 게임을 만드세요:
- 3개의 문제
- 정답/오답 피드백
- 최종 점수 표시

## 정리

| 개념 | 설명 |
|------|------|
| Gem | Ruby 패키지/라이브러리 |
| Bundler | gem 의존성 관리 도구 |
| Gemfile | 프로젝트 gem 목록 |
| Gemfile.lock | 정확한 버전 기록 |
| `bundle install` | gem 설치 |
| `bundle exec` | Bundler 환경에서 실행 |

## 다음 챕터

[Chapter 11: HTTP 요청 — 웹과 대화하기](../chapter11-http-requests/)
