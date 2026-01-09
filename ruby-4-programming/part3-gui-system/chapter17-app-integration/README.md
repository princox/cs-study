# Chapter 17: 완성된 앱 만들기 — 통합과 마무리

## 학습 목표

- 설정 파일 (YAML/JSON) 관리를 배운다
- 로깅 시스템을 구축한다
- 에러 복구와 사용자 피드백을 구현한다
- 앱 배포 준비를 한다

## 설정 파일 관리

### YAML 설정

```ruby
require "yaml"

class AppConfig
  CONFIG_PATH = File.expand_path("~/.myapp.yml")

  DEFAULTS = {
    "theme" => "dark",
    "language" => "ko",
    "auto_save" => true,
    "max_items" => 100
  }

  def self.load
    if File.exist?(CONFIG_PATH)
      YAML.load_file(CONFIG_PATH) || DEFAULTS
    else
      save(DEFAULTS)
      DEFAULTS
    end
  end

  def self.save(config)
    File.write(CONFIG_PATH, config.to_yaml)
  end

  def self.get(key)
    load[key.to_s]
  end

  def self.set(key, value)
    config = load
    config[key.to_s] = value
    save(config)
  end
end

# 사용
AppConfig.set("theme", "light")
puts AppConfig.get("theme")  # => light
```

### JSON 설정

```ruby
require "json"

class JsonConfig
  CONFIG_PATH = "config.json"

  def self.load
    return {} unless File.exist?(CONFIG_PATH)
    JSON.parse(File.read(CONFIG_PATH))
  rescue JSON::ParserError
    {}
  end

  def self.save(config)
    File.write(CONFIG_PATH, JSON.pretty_generate(config))
  end
end
```

## 로깅 시스템

### Ruby 표준 Logger

```ruby
require "logger"

class AppLogger
  def initialize(app_name)
    log_path = File.expand_path("~/.#{app_name}.log")

    @logger = Logger.new(log_path, "daily")
    @logger.level = Logger::INFO

    # 출력 포맷 설정
    @logger.formatter = proc do |severity, datetime, progname, msg|
      "[#{datetime.strftime('%Y-%m-%d %H:%M:%S')}] #{severity}: #{msg}\n"
    end
  end

  def info(message)
    @logger.info(message)
    puts "ℹ️ #{message}"
  end

  def warn(message)
    @logger.warn(message)
    puts "⚠️ #{message}"
  end

  def error(message)
    @logger.error(message)
    puts "❌ #{message}"
  end

  def success(message)
    @logger.info("[SUCCESS] #{message}")
    puts "✅ #{message}"
  end
end

# 사용
logger = AppLogger.new("desktop_cleaner")
logger.info("앱 시작")
logger.success("파일 정리 완료")
logger.error("파일 이동 실패")
```

### 로그 레벨

| 레벨 | 용도 |
|------|------|
| DEBUG | 개발 중 상세 정보 |
| INFO | 일반 정보 |
| WARN | 경고 |
| ERROR | 에러 |
| FATAL | 치명적 에러 |

## 사용자 피드백

### 진행 상황 표시

```ruby
def process_files(files)
  total = files.size

  files.each.with_index(1) do |file, index|
    progress = (index.to_f / total * 100).round(1)
    print "\r처리 중... #{progress}% (#{index}/#{total})"

    process_single_file(file)
  end

  puts "\n완료!"
end
```

### 확인 대화상자

```ruby
def confirm(message)
  print "#{message} (y/n): "
  response = gets.chomp.downcase
  response == "y" || response == "yes"
end

if confirm("정말 삭제하시겠습니까?")
  delete_files
else
  puts "취소되었습니다"
end
```

## 앱 구조 예시

```ruby
# app.rb
require_relative "lib/config"
require_relative "lib/logger"
require_relative "lib/file_scanner"
require_relative "lib/file_mover"

module DesktopCleaner
  class App
    def initialize
      @config = Config.load
      @logger = Logger.new("desktop_cleaner")
    end

    def run
      @logger.info("앱 시작")

      begin
        scan_result = scan_files
        move_files(scan_result) if confirm_action(scan_result)
      rescue => e
        @logger.error("에러 발생: #{e.message}")
        show_error(e)
      ensure
        @logger.info("앱 종료")
      end
    end

    private

    def scan_files
      scanner = FileScanner.new(@config.target_folder)
      scanner.scan
    end

    def move_files(scan_result)
      mover = FileMover.new(@config.target_folder, logger: @logger)
      mover.organize(scan_result)
    end

    def confirm_action(scan_result)
      # 사용자 확인
    end

    def show_error(error)
      # 에러 표시
    end
  end
end

DesktopCleaner::App.new.run
```

## 환경 변수 활용

```ruby
# .env 파일 사용 (dotenv gem)
require "dotenv/load"

api_key = ENV["API_KEY"]
debug_mode = ENV["DEBUG"] == "true"

# 기본값 설정
timeout = ENV.fetch("TIMEOUT", "30").to_i
```

## 앱 배포

### 실행 가능한 스크립트

```ruby
#!/usr/bin/env ruby
# bin/desktop_cleaner

require_relative "../lib/app"

DesktopCleaner::App.new.run
```

### 권한 설정

```bash
chmod +x bin/desktop_cleaner
```

### PATH에 추가

```bash
# ~/.bashrc 또는 ~/.zshrc
export PATH="$PATH:/path/to/desktop_cleaner/bin"
```

## 연습 문제

### 문제 1: 설정 관리자

사용자가 설정을 확인/수정할 수 있는 CLI 메뉴를 만드세요.

### 문제 2: 로그 뷰어

로그 파일을 읽어 최근 N개 항목을 보여주는 기능을 구현하세요.

### 문제 3: 에러 리포트

에러 발생 시 파일로 저장하고 사용자에게 안내하는 시스템을 만드세요.

## 정리

| 개념 | 설명 |
|------|------|
| YAML.load_file | YAML 설정 로드 |
| Logger | 표준 로깅 |
| ENV | 환경 변수 |
| chmod +x | 실행 권한 |

## 다음: Part 3 메인 프로젝트

[스마트 데스크탑 클리너](../project-desktop-cleaner/)

Part 3에서 배운 모든 개념을 통합한 GUI 앱을 만들어봅시다!
