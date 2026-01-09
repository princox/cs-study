# Chapter 14: 파일 시스템 다루기 (File I/O)

## 학습 목표

- `File` 클래스로 파일을 읽고 쓴다
- `Dir` 클래스로 디렉토리를 탐색한다
- `FileUtils`로 파일을 복사/이동/삭제한다
- 경로를 안전하게 다룬다 (`File.join`, `File.expand_path`)
- 블록을 활용한 안전한 파일 처리를 배운다

## 파일 읽기

### 전체 읽기

```ruby
# 파일 전체를 문자열로
content = File.read("data.txt")
puts content

# 파일을 줄 단위 배열로
lines = File.readlines("data.txt")
lines.each { |line| puts line }
```

### 블록으로 읽기 (권장)

```ruby
# 블록이 끝나면 자동으로 파일 닫힘
File.open("data.txt", "r") do |file|
  file.each_line do |line|
    puts line
  end
end
```

### 큰 파일 처리

```ruby
# 한 줄씩 읽어 메모리 절약
File.foreach("large_file.txt") do |line|
  process(line)
end
```

## 파일 쓰기

### 덮어쓰기

```ruby
File.write("output.txt", "Hello, Ruby!")

# 또는 블록 사용
File.open("output.txt", "w") do |file|
  file.puts "첫 번째 줄"
  file.puts "두 번째 줄"
end
```

### 추가 (Append)

```ruby
File.open("log.txt", "a") do |file|
  file.puts "[#{Time.now}] 로그 메시지"
end
```

### 파일 모드

| 모드 | 설명 |
|------|------|
| "r" | 읽기 (기본) |
| "w" | 쓰기 (덮어씀) |
| "a" | 추가 |
| "r+" | 읽기/쓰기 |
| "w+" | 읽기/쓰기 (덮어씀) |

## 파일 정보

```ruby
path = "test.rb"

File.exist?(path)      # 존재 여부
File.file?(path)       # 파일인지
File.directory?(path)  # 디렉토리인지
File.size(path)        # 파일 크기 (bytes)
File.basename(path)    # 파일명 ("test.rb")
File.extname(path)     # 확장자 (".rb")
File.dirname(path)     # 디렉토리 ("/path/to")

# 상세 정보
stat = File.stat(path)
stat.size       # 크기
stat.mtime      # 수정 시간
stat.atime      # 접근 시간
```

## 디렉토리 탐색 (Dir)

### 기본 탐색

```ruby
# 현재 디렉토리 내용
Dir.entries(".")  # [".", "..", "file1.rb", "dir1", ...]

# 숨김 파일 제외
Dir.children(".")  # ["file1.rb", "dir1", ...]
```

### glob 패턴

```ruby
# 모든 Ruby 파일
Dir.glob("*.rb")

# 하위 디렉토리 포함
Dir.glob("**/*.rb")

# 특정 확장자들
Dir.glob("*.{jpg,png,gif}")

# 모든 파일과 폴더
Dir.glob("*")
```

### 디렉토리 생성/삭제

```ruby
Dir.mkdir("new_folder")
Dir.rmdir("empty_folder")  # 빈 폴더만 삭제 가능
```

## FileUtils: 고급 파일 작업

```ruby
require "fileutils"

# 복사
FileUtils.cp("source.txt", "dest.txt")
FileUtils.cp_r("source_dir", "dest_dir")  # 재귀적 복사

# 이동/이름 변경
FileUtils.mv("old.txt", "new.txt")
FileUtils.mv("file.txt", "dir/")

# 삭제
FileUtils.rm("file.txt")
FileUtils.rm_rf("directory")  # 재귀적 삭제 (주의!)

# 디렉토리 생성 (중간 경로 포함)
FileUtils.mkdir_p("a/b/c/d")
```

## 경로 다루기

### 안전한 경로 조합

```ruby
# 플랫폼에 맞는 경로 구분자 사용
path = File.join("users", "documents", "file.txt")
# Unix: "users/documents/file.txt"
# Windows: "users\\documents\\file.txt"
```

### 경로 확장

```ruby
# ~ 확장
File.expand_path("~/Desktop")
# => "/Users/username/Desktop"

# 상대 경로 → 절대 경로
File.expand_path("../file.txt")
```

## 실습: 파일 확장자별 분류기

```ruby
require "fileutils"

def categorize_extension(ext)
  case ext.downcase
  when ".jpg", ".jpeg", ".png", ".gif", ".webp"
    "이미지"
  when ".mp4", ".mov", ".avi", ".mkv"
    "영상"
  when ".mp3", ".wav", ".flac"
    "음악"
  when ".pdf", ".doc", ".docx", ".txt", ".md"
    "문서"
  when ".zip", ".rar", ".7z", ".tar"
    "압축"
  when ".rb", ".py", ".js", ".html", ".css"
    "코드"
  else
    "기타"
  end
end

# 현재 폴더 파일 분석
categories = Hash.new { |h, k| h[k] = [] }

Dir.glob("*").each do |file|
  next unless File.file?(file)

  ext = File.extname(file)
  category = categorize_extension(ext)
  categories[category] << file
end

categories.each do |category, files|
  puts "\n📁 #{category} (#{files.size}개)"
  files.each { puts "   - #{_1}" }
end
```

## 연습 문제

### 문제 1: 파일 크기 분석

폴더 내 파일들의:
- 총 개수
- 총 크기
- 가장 큰 파일 이름과 크기

### 문제 2: 로그 파일 생성

프로그램 실행 시마다 로그 파일에 시간과 메시지를 추가하세요.

### 문제 3: 백업 스크립트

특정 폴더를 날짜별로 백업하는 스크립트를 작성하세요.

## 정리

| 개념 | 설명 |
|------|------|
| File.read | 파일 전체 읽기 |
| File.write | 파일 쓰기 |
| File.open | 블록으로 파일 처리 |
| Dir.glob | 패턴으로 파일 검색 |
| FileUtils.cp | 파일 복사 |
| FileUtils.mv | 파일 이동 |
| File.join | 경로 조합 |

## 다음 챕터

[Chapter 15: 예외 처리 — 실패에 대비하기](../chapter15-exception-handling/)
