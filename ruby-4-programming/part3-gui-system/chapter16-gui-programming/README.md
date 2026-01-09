# Chapter 16: GUI 프로그래밍 — 눈에 보이는 앱

## 학습 목표

- GUI 라이브러리 선택과 설치를 한다
- 윈도우, 버튼, 레이블 등 기본 요소를 사용한다
- 이벤트 처리 (클릭, 입력)를 구현한다
- 레이아웃 구성 (수직/수평 박스)을 배운다

## GUI 라이브러리 선택

### Ruby GUI 옵션

| 라이브러리 | 특징 |
|-----------|------|
| Glimmer DSL for LibUI | 가벼움, 크로스 플랫폼 |
| Shoes | 간단하고 배우기 쉬움 |
| Ruby-GNOME | GTK 기반, 기능 풍부 |
| FXRuby | FOX Toolkit 기반 |

이 강좌에서는 **Glimmer DSL for LibUI**를 사용합니다.

## 설치

```ruby
# Gemfile
source "https://rubygems.org"
gem "glimmer-dsl-libui"
```

```bash
bundle install
```

## 첫 번째 윈도우

```ruby
require "glimmer-dsl-libui"

include Glimmer

window("첫 번째 GUI 앱", 300, 200) {
  label("안녕하세요, Ruby GUI!")
}.show
```

## 기본 위젯

### Label (텍스트)

```ruby
window("라벨 예제", 300, 100) {
  label("이것은 라벨입니다")
}.show
```

### Button (버튼)

```ruby
window("버튼 예제", 300, 100) {
  button("클릭하세요!") {
    on_clicked do
      puts "버튼이 클릭됨!"
    end
  }
}.show
```

### Entry (텍스트 입력)

```ruby
window("입력 예제", 300, 100) {
  entry {
    text "기본 텍스트"

    on_changed do |e|
      puts "입력됨: #{e.text}"
    end
  }
}.show
```

## 레이아웃

### Vertical Box (수직)

```ruby
window("수직 레이아웃", 300, 200) {
  vertical_box {
    label("위")
    label("중간")
    label("아래")
  }
}.show
```

### Horizontal Box (수평)

```ruby
window("수평 레이아웃", 400, 100) {
  horizontal_box {
    label("왼쪽")
    label("가운데")
    label("오른쪽")
  }
}.show
```

### 중첩 레이아웃

```ruby
window("복합 레이아웃", 400, 200) {
  vertical_box {
    horizontal_box {
      label("이름:")
      entry { text "홍길동" }
    }
    horizontal_box {
      label("나이:")
      entry { text "25" }
    }
    button("저장") {
      on_clicked { puts "저장됨!" }
    }
  }
}.show
```

## 대화상자

### 메시지 박스

```ruby
window("대화상자", 300, 100) {
  button("알림") {
    on_clicked do
      msg_box("알림", "작업이 완료되었습니다!")
    end
  }
}.show
```

### 에러 메시지

```ruby
msg_box_error("에러", "문제가 발생했습니다!")
```

## 실습: 간단한 계산기

```ruby
require "glimmer-dsl-libui"

include Glimmer

@result = ""

window("Ruby 계산기", 250, 300) {
  margined true

  vertical_box {
    # 결과 표시
    entry { |e|
      @display = e
      text @result
      read_only true
    }

    # 버튼 그리드
    grid {
      buttons = %w[7 8 9 /
                   4 5 6 *
                   1 2 3 -
                   C 0 = +]

      buttons.each_slice(4).with_index do |row, row_idx|
        row.each_with_index do |btn_text, col_idx|
          button(btn_text) {
            left col_idx
            top row_idx

            on_clicked do
              case btn_text
              when "C"
                @result = ""
              when "="
                @result = eval(@result).to_s rescue "Error"
              else
                @result += btn_text
              end
              @display.text = @result
            end
          }
        end
      end
    }
  }
}.show
```

## 상태 관리

```ruby
require "glimmer-dsl-libui"

include Glimmer

@count = 0

window("카운터", 200, 100) {
  vertical_box {
    @label = label("카운트: 0")

    horizontal_box {
      button("-") {
        on_clicked do
          @count -= 1
          @label.text = "카운트: #{@count}"
        end
      }

      button("+") {
        on_clicked do
          @count += 1
          @label.text = "카운트: #{@count}"
        end
      }
    }
  }
}.show
```

## 파일 선택 대화상자

```ruby
window("파일 선택", 300, 100) {
  vertical_box {
    @path_label = label("선택된 파일 없음")

    button("파일 열기") {
      on_clicked do
        file = open_file
        @path_label.text = file || "취소됨"
      end
    }

    button("폴더 열기") {
      on_clicked do
        folder = open_folder
        @path_label.text = folder || "취소됨"
      end
    }
  }
}.show
```

## 연습 문제

### 문제 1: 로그인 폼

- 아이디, 비밀번호 입력 필드
- 로그인 버튼
- 입력 검증

### 문제 2: 할 일 목록

- 할 일 입력 필드
- 추가 버튼
- 목록 표시

### 문제 3: 단위 변환기

- 숫자 입력
- 단위 선택 (km ↔ mile)
- 변환 결과 표시

## 정리

| 개념 | 설명 |
|------|------|
| window | 메인 윈도우 |
| label | 텍스트 표시 |
| button | 클릭 버튼 |
| entry | 텍스트 입력 |
| vertical_box | 수직 레이아웃 |
| horizontal_box | 수평 레이아웃 |
| on_clicked | 클릭 이벤트 |
| msg_box | 대화상자 |

## 다음 챕터

[Chapter 17: 완성된 앱 만들기 — 통합과 마무리](../chapter17-app-integration/)
