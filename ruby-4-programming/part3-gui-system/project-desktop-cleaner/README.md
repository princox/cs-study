# Part 3 메인 프로젝트: 스마트 데스크탑 클리너 (GUI)

## 프로젝트 개요

바탕화면의 파일들을 **확장자별로 자동 분류**하여 정리해주는 GUI 앱입니다.

Part 3에서 배운 모든 개념을 통합합니다:
- 파일 시스템 조작 (File, Dir, FileUtils)
- 예외 처리와 에러 복구
- GUI 프로그래밍
- 설정 파일과 로깅

## 구현 기능

1. **폴더 선택**: 정리할 폴더 지정 (기본: 바탕화면)
2. **미리보기**: 정리될 파일 목록 미리 확인
3. **자동 분류**: 확장자별 폴더 생성 및 파일 이동
4. **결과 리포트**: 정리된 파일 수, 생성된 폴더 등 요약
5. **설정 저장**: 사용자 설정 기억

## 파일 구조

```
project-desktop-cleaner/
├── README.md
├── Gemfile
├── main.rb
├── lib/
│   ├── config.rb
│   ├── logger.rb
│   ├── file_scanner.rb
│   └── file_mover.rb
└── ui/
    └── main_window.rb
```

## 설치 및 실행

```bash
cd project-desktop-cleaner
bundle install
bundle exec ruby main.rb
```

## 실행 화면 예시

```
┌─────────────────────────────────────────┐
│    🧹 스마트 데스크탑 클리너              │
├─────────────────────────────────────────┤
│ 정리할 폴더: [~/Desktop        ] [선택]  │
├─────────────────────────────────────────┤
│          [🔍 파일 스캔]                  │
├─────────────────────────────────────────┤
│ 스캔 결과:                               │
│                                         │
│ 📷 이미지: 15개                          │
│   - photo1.jpg                          │
│   - screenshot.png                      │
│   ... 외 13개                           │
│                                         │
│ 📄 문서: 8개                            │
│   - report.pdf                          │
│   - notes.txt                           │
│   ... 외 6개                            │
├─────────────────────────────────────────┤
│ [✨ 정리 시작] [⚙️ 설정] [❌ 종료]        │
└─────────────────────────────────────────┘
```

## 학습 포인트

### 1. 파일 분류 로직

```ruby
CATEGORIES = {
  images: %w[.jpg .jpeg .png .gif .webp],
  documents: %w[.pdf .doc .docx .txt .md],
  videos: %w[.mp4 .mov .avi .mkv],
  audio: %w[.mp3 .wav .flac],
  archives: %w[.zip .rar .7z]
}
```

### 2. 안전한 파일 이동

```ruby
def move_file(source, dest_folder)
  filename = File.basename(source)
  dest = File.join(dest_folder, filename)

  # 중복 처리
  if File.exist?(dest)
    base = File.basename(filename, ".*")
    ext = File.extname(filename)
    counter = 1
    while File.exist?(dest)
      dest = File.join(dest_folder, "#{base}_#{counter}#{ext}")
      counter += 1
    end
  end

  FileUtils.mv(source, dest)
end
```

### 3. 예외 처리

```ruby
begin
  FileUtils.mv(source, dest)
rescue Errno::EACCES
  @logger.error("권한 없음: #{source}")
rescue Errno::ENOENT
  @logger.error("파일 없음: #{source}")
end
```

## 확장 아이디어

1. **규칙 커스터마이징**: 사용자 정의 분류 규칙
2. **휴지통으로 이동**: 삭제 대신 휴지통
3. **되돌리기**: 마지막 작업 취소
4. **자동 실행**: 주기적 자동 정리
5. **중복 파일 감지**: 동일 파일 찾기

## 커리큘럼 완료!

축하합니다! Ruby 4.0 프로그래밍 입문 과정을 모두 완료했습니다.

### 배운 내용 요약

| Part | 주제 | 프로젝트 |
|------|------|---------|
| Part 1 | 기초 문법 | 텍스트 로그라이크 게임 |
| Part 2 | OOP & 라이브러리 | 실시간 정보 수집기 |
| Part 3 | GUI & 시스템 | 데스크탑 클리너 |

### 다음 단계

1. **Ruby 심화**: 메타프로그래밍, 블록/Proc/Lambda
2. **Rails 입문**: MVC 패턴, ActiveRecord
3. **실전 프로젝트**: 웹 앱, API 서버
