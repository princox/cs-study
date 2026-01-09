# Chapter 6: 메서드 — 반복되는 코드를 함수로!

## 학습 목표

- 메서드 정의 (`def...end`)를 익힌다
- 매개변수와 반환값을 이해한다
- 기본값 매개변수, 키워드 매개변수를 사용한다
- `return`의 생략 규칙을 알아본다
- `!`와 `?`로 끝나는 메서드 명명 규칙을 배운다

## 메서드란?

메서드는 **재사용 가능한 코드 블록**입니다.
반복되는 코드를 메서드로 만들면 코드가 깔끔해집니다.

```ruby
# 메서드 없이
puts "=" * 30
puts "게임 시작"
puts "=" * 30

# ... 다른 코드 ...

puts "=" * 30
puts "게임 종료"
puts "=" * 30
```

```ruby
# 메서드 사용
def print_banner(message)
  puts "=" * 30
  puts message
  puts "=" * 30
end

print_banner("게임 시작")
# ... 다른 코드 ...
print_banner("게임 종료")
```

## 기본 메서드 정의

```ruby
def greet
  puts "안녕하세요!"
end

# 호출
greet  # => 안녕하세요!
```

## 매개변수 (Parameters)

```ruby
def greet(name)
  puts "안녕하세요, #{name}님!"
end

greet("철수")  # => 안녕하세요, 철수님!
greet("영희")  # => 안녕하세요, 영희님!
```

### 여러 매개변수

```ruby
def attack(attacker, target, damage)
  puts "#{attacker}가 #{target}에게 #{damage} 데미지!"
end

attack("용사", "고블린", 25)
```

## 반환값 (Return)

### 명시적 return

```ruby
def add(a, b)
  return a + b
end

result = add(3, 5)
puts result  # => 8
```

### 암묵적 반환 (Ruby 특징!)

Ruby에서는 **마지막 표현식**이 자동으로 반환됩니다:

```ruby
def add(a, b)
  a + b  # return 생략 가능!
end

result = add(3, 5)
puts result  # => 8
```

### 여러 값 반환

```ruby
def divmod(a, b)
  [a / b, a % b]  # 배열로 반환
end

quotient, remainder = divmod(10, 3)
puts "몫: #{quotient}, 나머지: #{remainder}"
```

## 기본값 매개변수

```ruby
def greet(name = "손님")
  puts "안녕하세요, #{name}님!"
end

greet("철수")  # => 안녕하세요, 철수님!
greet          # => 안녕하세요, 손님! (기본값 사용)
```

### 게임에서 활용

```ruby
def create_character(name, hp = 100, attack = 10)
  { name: name, hp: hp, attack: attack }
end

hero = create_character("용사")
boss = create_character("드래곤", 500, 50)

p hero  # => {:name=>"용사", :hp=>100, :attack=>10}
p boss  # => {:name=>"드래곤", :hp=>500, :attack=>50}
```

## 키워드 매개변수

순서에 상관없이 이름으로 값을 전달할 수 있습니다:

```ruby
def create_character(name:, hp: 100, attack: 10)
  { name: name, hp: hp, attack: attack }
end

# 순서 상관없이 호출 가능
hero = create_character(name: "용사", attack: 15)
boss = create_character(hp: 500, name: "드래곤", attack: 50)
```

### 일반 매개변수와 혼합

```ruby
def attack(attacker, target, damage:, critical: false)
  actual_damage = critical ? damage * 2 : damage
  puts "#{attacker}가 #{target}에게 #{actual_damage} 데미지!"
end

attack("용사", "고블린", damage: 20)
attack("용사", "고블린", damage: 20, critical: true)
```

## 메서드 명명 규칙

### ? (물음표) 메서드

**boolean을 반환**하는 메서드에 사용:

```ruby
def alive?(hp)
  hp > 0
end

puts alive?(50)   # => true
puts alive?(0)    # => false
```

### ! (느낌표) 메서드

**원본을 변경**하거나 **위험한 동작**을 하는 메서드에 사용:

```ruby
name = "ruby"

puts name.upcase   # => "RUBY" (원본 유지)
puts name          # => "ruby"

name.upcase!       # 원본 변경!
puts name          # => "RUBY"
```

```ruby
def level_up!(character)
  character[:level] += 1
  character[:hp] += 20
  character[:attack] += 5
end

hero = { name: "용사", level: 1, hp: 100, attack: 15 }
level_up!(hero)
p hero  # level, hp, attack이 변경됨
```

## 전투 시스템 예제

```ruby
def calculate_damage(base_attack, critical_chance: 0.1)
  is_critical = rand < critical_chance
  damage = is_critical ? base_attack * 2 : base_attack
  { damage: damage, critical: is_critical }
end

def attack(attacker, target)
  result = calculate_damage(attacker[:attack])
  target[:hp] -= result[:damage]

  critical_text = result[:critical] ? "💥 크리티컬! " : ""
  puts "#{critical_text}#{attacker[:name]}의 공격! #{result[:damage]} 데미지!"
  puts "#{target[:name]}의 남은 HP: #{[target[:hp], 0].max}"
end

# 사용 예시
player = { name: "용사", hp: 100, attack: 20 }
monster = { name: "고블린", hp: 50, attack: 10 }

attack(player, monster)
```

## 미니 실습: "레벨업 시스템"

```ruby
def level_up!(character)
  character[:level] += 1
  character[:hp] += 20
  character[:attack] += 5

  puts "🎊 레벨 업! Lv.#{character[:level]}"
  puts "   HP +20 → #{character[:hp]}"
  puts "   ATK +5 → #{character[:attack]}"
end

def gain_exp!(character, amount)
  character[:exp] += amount
  puts "✨ #{amount} 경험치 획득! (#{character[:exp]}/100)"

  if character[:exp] >= 100
    character[:exp] -= 100
    level_up!(character)
  end
end

hero = { name: "용사", level: 1, hp: 100, attack: 15, exp: 0 }

puts "=== 전투 시작 ==="
gain_exp!(hero, 50)
gain_exp!(hero, 30)
gain_exp!(hero, 40)  # 레벨업!
```

## 연습 문제

### 문제 1: 체력 회복 메서드

`heal(character, amount)` 메서드를 만드세요:
- 현재 HP에 amount를 추가
- 최대 HP를 초과하지 않도록 제한
- 회복된 양과 현재 HP 출력

### 문제 2: 데미지 계산 메서드

`calculate_final_damage(attack, defense)` 메서드:
- 최종 데미지 = 공격력 - 방어력
- 최소 1 데미지는 보장
- 결과 반환

### 문제 3: 상점 구매 메서드

`buy_item(player, item_name, price)` 메서드:
- 골드가 충분하면 구매 성공, 골드 차감
- 부족하면 실패 메시지 출력
- 성공/실패 여부 반환 (true/false)

## 정리

| 개념 | 설명 | 예시 |
|------|------|------|
| 메서드 정의 | `def...end` | `def greet ... end` |
| 매개변수 | 입력값 | `def add(a, b)` |
| 반환값 | 마지막 표현식 자동 반환 | `a + b` |
| 기본값 | 기본 매개변수 값 | `def greet(name = "손님")` |
| 키워드 매개변수 | 이름으로 전달 | `def foo(name:, age:)` |
| `?` 메서드 | boolean 반환 | `alive?(hp)` |
| `!` 메서드 | 원본 변경 | `level_up!(char)` |

## 다음: Part 1 메인 프로젝트

[텍스트 로그라이크 미니 게임](../project-roguelike-game/)

Part 1에서 배운 모든 개념을 통합한 게임을 만들어봅시다!
