# Chapter 15: 예외 처리 — 실패에 대비하기

## 학습 목표

- `begin...rescue...ensure...end` 구조를 익힌다
- 예외 클래스 계층 구조를 이해한다
- 커스텀 예외 클래스를 만든다
- `raise`로 예외를 발생시킨다
- 로깅과 에러 리포트를 구현한다

## 기본 예외 처리

```ruby
begin
  # 위험한 코드
  result = 10 / 0
rescue
  # 에러 발생 시 실행
  puts "에러가 발생했습니다!"
end
```

### 예외 정보 얻기

```ruby
begin
  File.read("없는파일.txt")
rescue => e
  puts "에러 타입: #{e.class}"
  puts "에러 메시지: #{e.message}"
  puts "발생 위치: #{e.backtrace.first}"
end
```

## 특정 예외 처리

```ruby
begin
  # 코드
rescue ZeroDivisionError
  puts "0으로 나눌 수 없습니다"
rescue Errno::ENOENT
  puts "파일을 찾을 수 없습니다"
rescue StandardError => e
  puts "기타 에러: #{e.message}"
end
```

### 여러 예외 한번에

```ruby
begin
  # 코드
rescue Errno::ENOENT, Errno::EACCES => e
  puts "파일 접근 에러: #{e.message}"
end
```

## ensure: 항상 실행

```ruby
file = nil
begin
  file = File.open("data.txt", "r")
  # 파일 처리
rescue => e
  puts "에러: #{e.message}"
ensure
  # 에러 발생 여부와 관계없이 항상 실행
  file&.close
  puts "파일 닫힘"
end
```

## else: 에러 없을 때

```ruby
begin
  result = calculate_something
rescue => e
  puts "계산 실패: #{e.message}"
else
  # 에러가 없을 때만 실행
  puts "계산 성공: #{result}"
ensure
  puts "처리 완료"
end
```

## raise: 예외 발생시키기

```ruby
def validate_age(age)
  raise ArgumentError, "나이는 양수여야 합니다" if age < 0
  raise ArgumentError, "나이가 너무 큽니다" if age > 150
  age
end

begin
  validate_age(-5)
rescue ArgumentError => e
  puts "검증 실패: #{e.message}"
end
```

## 커스텀 예외 클래스

```ruby
# 기본 에러 클래스
class GameError < StandardError; end

# 구체적인 에러들
class InvalidMoveError < GameError; end
class InsufficientGoldError < GameError; end
class InventoryFullError < GameError; end

class Player
  MAX_INVENTORY = 10

  def initialize
    @gold = 100
    @inventory = []
  end

  def buy_item(item, price)
    raise InsufficientGoldError, "골드가 부족합니다 (필요: #{price}, 보유: #{@gold})" if @gold < price
    raise InventoryFullError, "인벤토리가 가득 찼습니다" if @inventory.size >= MAX_INVENTORY

    @gold -= price
    @inventory << item
    puts "#{item} 구매 완료!"
  end
end

player = Player.new
begin
  player.buy_item("검", 50)
  player.buy_item("방패", 200)  # 골드 부족!
rescue InsufficientGoldError => e
  puts "❌ #{e.message}"
rescue InventoryFullError => e
  puts "❌ #{e.message}"
rescue GameError => e
  puts "게임 에러: #{e.message}"
end
```

## 예외 클래스 계층

```
Exception
├── NoMemoryError
├── ScriptError
│   ├── LoadError
│   └── SyntaxError
├── SignalException
└── StandardError (대부분 여기서 상속)
    ├── ArgumentError
    ├── IOError
    ├── NameError
    ├── RuntimeError
    ├── TypeError
    └── ZeroDivisionError
```

> **팁**: 일반적으로 `StandardError`를 상속받아 커스텀 예외를 만듭니다.

## 실용적인 에러 처리 패턴

### retry: 재시도

```ruby
attempts = 0

begin
  attempts += 1
  puts "시도 #{attempts}..."
  raise "일시적 오류" if attempts < 3
  puts "성공!"
rescue
  retry if attempts < 3
  puts "최대 재시도 횟수 초과"
end
```

### 기본값 반환

```ruby
def safe_divide(a, b)
  a / b
rescue ZeroDivisionError
  0  # 기본값 반환
end

puts safe_divide(10, 2)  # => 5
puts safe_divide(10, 0)  # => 0
```

### 결과 객체 패턴

```ruby
def safe_operation
  yield
  { success: true }
rescue => e
  { success: false, error: e.message }
end

result = safe_operation { 10 / 0 }
if result[:success]
  puts "성공!"
else
  puts "실패: #{result[:error]}"
end
```

## 파일 작업 예외 처리

```ruby
class FileOrganizer
  class Error < StandardError; end
  class PermissionError < Error; end
  class NotFoundError < Error; end

  def move_file(source, destination)
    raise NotFoundError, "파일을 찾을 수 없습니다: #{source}" unless File.exist?(source)

    begin
      FileUtils.mv(source, destination)
      puts "✅ 이동 완료: #{source} -> #{destination}"
    rescue Errno::EACCES
      raise PermissionError, "권한이 없습니다: #{source}"
    rescue Errno::ENOENT
      raise NotFoundError, "경로를 찾을 수 없습니다: #{destination}"
    end
  end

  def safe_operation
    yield
  rescue Error => e
    puts "⚠️ 작업 실패: #{e.message}"
    false
  rescue StandardError => e
    puts "❌ 예상치 못한 오류: #{e.class} - #{e.message}"
    false
  end
end
```

## 연습 문제

### 문제 1: 안전한 숫자 변환

사용자 입력을 숫자로 변환하되, 실패 시 기본값 반환:

```ruby
def safe_to_i(str, default: 0)
  # 구현하세요
end
```

### 문제 2: 재시도 로직

네트워크 요청을 3번까지 재시도하는 함수를 만드세요.

### 문제 3: 커스텀 예외 계층

게임을 위한 예외 계층을 설계하세요:
- BattleError, InventoryError, QuestError 등

## 정리

| 개념 | 설명 |
|------|------|
| begin...rescue | 기본 예외 처리 |
| rescue => e | 예외 객체 캡처 |
| ensure | 항상 실행되는 블록 |
| raise | 예외 발생 |
| retry | 재시도 |
| 커스텀 예외 | StandardError 상속 |

## 다음 챕터

[Chapter 16: GUI 프로그래밍 — 눈에 보이는 앱](../chapter16-gui-programming/)
