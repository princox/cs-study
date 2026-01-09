# Chapter 2: 변수 — 게임 캐릭터의 스탯 만들기

## 학습 목표

- 변수 선언과 할당을 이해한다
- 변수 명명 규칙(스네이크_케이스)을 익힌다
- 문자열 보간(interpolation) `#{}`을 사용한다
- Ruby 4.0의 기본 내장 `Set`을 활용한다

## 변수란?

변수는 데이터를 저장하는 **이름표가 붙은 상자**입니다.

```ruby
# 변수에 값 할당
player_name = "용사"
player_hp = 100

# 변수 사용
puts player_name  # => 용사
puts player_hp    # => 100
```

## Ruby의 변수 특징

### 타입 선언이 필요 없다!

다른 언어와 달리 Ruby는 타입을 명시하지 않아도 됩니다:

```ruby
# Java 스타일 (Ruby에선 불필요)
# String name = "용사";
# int hp = 100;

# Ruby 스타일 - 깔끔!
name = "용사"
hp = 100
level = 1.5  # 실수도 OK
is_alive = true  # 불리언도 OK
```

### 동적 타입

같은 변수에 다른 타입의 값을 넣을 수 있습니다:

```ruby
data = 100      # 숫자
data = "백"     # 문자열로 변경
data = [1,2,3]  # 배열로 변경
```

> 하지만 실제 코드에서는 혼란을 피하기 위해 한 변수는 한 타입만 사용하는 것이 좋습니다!

## 변수 명명 규칙

### 스네이크_케이스 (snake_case)

Ruby에서는 **소문자와 밑줄**로 변수 이름을 짓습니다:

```ruby
# Good (Ruby 스타일)
player_name = "용사"
max_hp = 100
is_game_over = false

# Bad (다른 언어 스타일)
playerName = "용사"    # camelCase - 권장하지 않음
PlayerName = "용사"    # 대문자 시작은 상수/클래스용
```

### 명명 규칙 요약

| 종류 | 스타일 | 예시 |
|------|--------|------|
| 지역 변수 | snake_case | `player_hp`, `max_damage` |
| 상수 | SCREAMING_SNAKE_CASE | `MAX_LEVEL`, `PI` |
| 클래스 | PascalCase | `Player`, `GameManager` |

## 문자열 보간 (String Interpolation)

`#{}` 안에 변수나 표현식을 넣으면 문자열에 포함됩니다:

```ruby
player_name = "용사"
player_hp = 100
player_attack = 15

# 문자열 보간 사용
puts "#{player_name}의 HP: #{player_hp}, 공격력: #{player_attack}"
# => 용사의 HP: 100, 공격력: 15

# 표현식도 가능
puts "HP의 절반: #{player_hp / 2}"
# => HP의 절반: 50
```

> **주의**: 문자열 보간은 **큰따옴표(`"`)**에서만 작동합니다!

```ruby
name = "Ruby"
puts "Hello, #{name}!"  # => Hello, Ruby!
puts 'Hello, #{name}!'  # => Hello, #{name}! (작은따옴표는 그대로 출력)
```

## Ruby 4.0: Set 기본 내장

Ruby 4.0부터는 `Set`이 기본 내장되어 `require 'set'`이 필요 없습니다!

```ruby
# Ruby 4.0 이전
require 'set'
skills = Set.new(["베기", "방어"])

# Ruby 4.0 - require 불필요!
skills = Set["베기", "방어"]
skills.add("마법")
puts skills.include?("베기")  # => true
```

### Set vs Array

```ruby
# Array: 중복 허용, 순서 있음
array = ["베기", "베기", "방어"]
puts array.length  # => 3

# Set: 중복 불허, 순서 없음
set = Set["베기", "베기", "방어"]
puts set.size  # => 2
```

## 사용자 입력 받기

`gets` 메서드로 키보드 입력을 받을 수 있습니다:

```ruby
print "이름을 입력하세요: "
name = gets       # 입력 + 엔터키의 줄바꿈 포함
name = gets.chomp # 줄바꿈 제거 (더 자주 사용)

puts "안녕하세요, #{name}님!"
```

## 미니 실습: "캐릭터 생성기"

```ruby
print "당신의 이름을 입력하세요: "
name = gets.chomp

player = {
  name: name,
  hp: rand(80..120),      # 랜덤 HP (80~120)
  attack: rand(10..20),   # 랜덤 공격력 (10~20)
  skills: Set["베기", "방어"]  # Ruby 4.0: Set이 기본 내장!
}

puts "🎮 #{player[:name]} 탄생!"
puts "   HP: #{player[:hp]} | ATK: #{player[:attack]}"
puts "   스킬: #{player[:skills].to_a.join(', ')}"
```

### 실행 예시

```
당신의 이름을 입력하세요: 철수
🎮 철수 탄생!
   HP: 95 | ATK: 17
   스킬: 베기, 방어
```

## 연습 문제

### 문제 1: 몬스터 스탯 만들기

다음 정보를 저장하는 변수들을 만드세요:
- 몬스터 이름: "고블린"
- HP: 50
- 공격력: 10
- 경험치: 20

그리고 다음 형식으로 출력하세요:
```
[고블린] HP: 50, ATK: 10, EXP: 20
```

### 문제 2: 레벨업 계산

현재 레벨이 5이고, 필요 경험치가 `레벨 * 100`일 때:
- 다음 레벨업에 필요한 경험치를 계산하여 출력하세요
- 문자열 보간을 사용하세요

### 문제 3: 스킬 Set 만들기

플레이어의 스킬을 Set으로 만들고:
1. 초기 스킬: "베기", "방어"
2. "마법" 스킬 추가
3. "베기" 스킬이 있는지 확인
4. 전체 스킬 목록 출력

## 정리

| 개념 | 설명 | 예시 |
|------|------|------|
| 변수 할당 | `=` 사용 | `name = "용사"` |
| 스네이크_케이스 | 소문자 + 밑줄 | `player_hp` |
| 문자열 보간 | `#{}` 사용 | `"HP: #{hp}"` |
| 사용자 입력 | `gets.chomp` | `name = gets.chomp` |
| Set (Ruby 4.0) | 중복 없는 집합 | `Set["a", "b"]` |

## 다음 챕터

[Chapter 3: 조건문 — 전투의 승패를 가르다](../chapter03-conditionals/)
