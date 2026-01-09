# Chapter 3: 조건문 — 전투의 승패를 가르다

## 학습 목표

- `if`, `elsif`, `else`, `unless` 조건문을 사용한다
- 비교 연산자와 논리 연산자를 이해한다
- Ruby 4.0의 줄 시작 논리 연산자를 활용한다
- 삼항 연산자와 후위 조건문을 사용한다
- Pattern Matching(`case...in`)을 맛본다

## 기본 조건문: if/elsif/else

```ruby
player_hp = 30

if player_hp > 50
  puts "상태: 양호"
elsif player_hp > 20
  puts "상태: 위험"
else
  puts "상태: 치명적!"
end
```

### 조건문 구조

```ruby
if 조건1
  # 조건1이 참일 때 실행
elsif 조건2
  # 조건1이 거짓이고 조건2가 참일 때 실행
else
  # 모든 조건이 거짓일 때 실행
end
```

## 비교 연산자

| 연산자 | 의미 | 예시 |
|--------|------|------|
| `==` | 같다 | `hp == 100` |
| `!=` | 다르다 | `hp != 0` |
| `<` | 작다 | `hp < 50` |
| `>` | 크다 | `hp > 50` |
| `<=` | 작거나 같다 | `hp <= 100` |
| `>=` | 크거나 같다 | `hp >= 0` |

```ruby
player_hp = 75
max_hp = 100

puts player_hp == max_hp   # => false
puts player_hp < max_hp    # => true
puts player_hp >= 50       # => true
```

## 논리 연산자

| 연산자 | 의미 | 예시 |
|--------|------|------|
| `&&` | 그리고 (AND) | `hp > 0 && mp > 0` |
| `\|\|` | 또는 (OR) | `hp <= 0 \|\| surrendered` |
| `!` | 부정 (NOT) | `!is_dead` |

```ruby
hp = 50
mp = 30
is_poisoned = true

# AND: 둘 다 참이어야 참
if hp > 0 && mp > 0
  puts "전투 가능"
end

# OR: 하나라도 참이면 참
if hp <= 0 || is_poisoned
  puts "치료가 필요합니다"
end

# NOT: 참/거짓 반전
is_alive = true
if !is_alive
  puts "게임 오버"
end
```

## Ruby 4.0: 줄 시작 논리 연산자

Ruby 4.0에서는 논리 연산자가 **줄 시작**에 올 수 있습니다!

```ruby
player_hp = 30
monster_hp = 0

# Ruby 4.0: 논리 연산자가 줄 시작에 올 수 있음!
if player_hp > 0
   && monster_hp <= 0
  puts "🎉 승리!"
elsif player_hp <= 0
  puts "💀 패배..."
else
  puts "⚔️ 전투 계속!"
end
```

이전 버전에서는 줄 끝에 `&&`를 놓아야 했습니다:

```ruby
# 이전 방식 (여전히 작동)
if player_hp > 0 &&
   monster_hp <= 0
  puts "승리!"
end
```

## unless: if의 반대

`unless`는 조건이 **거짓**일 때 실행됩니다:

```ruby
hp = 0

# if로 작성
if hp <= 0
  puts "게임 오버"
end

# unless로 작성 (더 자연스러운 경우도 있음)
unless hp > 0
  puts "게임 오버"
end
```

> **팁**: `unless`는 단순한 조건에만 사용하세요. `elsif`와 함께 쓰면 읽기 어렵습니다.

## 후위 조건문

조건문을 **한 줄로** 간결하게 작성할 수 있습니다:

```ruby
hp = 100
damage = 30

# 일반 if문
if damage > 0
  puts "피해를 입었습니다!"
end

# 후위 조건문 (Ruby스러운 표현)
puts "피해를 입었습니다!" if damage > 0
puts "크리티컬!" if rand < 0.2
```

## 삼항 연산자

`조건 ? 참일때 : 거짓일때`

```ruby
hp = 30
status = hp > 50 ? "양호" : "위험"
puts status  # => 위험

# 활용 예시
damage = 20
is_critical = rand < 0.2
actual_damage = is_critical ? damage * 2 : damage
puts "데미지: #{actual_damage}"
```

## case문: 다중 조건 처리

```ruby
command = "attack"

case command
when "attack"
  puts "공격합니다!"
when "defend"
  puts "방어 자세를 취합니다!"
when "heal"
  puts "체력을 회복합니다!"
when "run"
  puts "도망칩니다!"
else
  puts "알 수 없는 명령입니다."
end
```

### 여러 값 매칭

```ruby
day = "토요일"

case day
when "월요일", "화요일", "수요일", "목요일", "금요일"
  puts "평일입니다"
when "토요일", "일요일"
  puts "주말입니다"
end
```

## Pattern Matching: case...in (맛보기)

Ruby 3.0+에서 추가된 강력한 기능입니다:

```ruby
choices = ["가위", "바위", "보"]
computer = choices.sample

print "가위/바위/보 중 하나를 입력: "
# player = gets.chomp
player = "가위"  # 테스트용

puts "컴퓨터: #{computer}"

result = case [player, computer]
         in [a, a]  # 같은 값이면 무승부
           "🤝 무승부!"
         in ["가위", "보"] | ["바위", "가위"] | ["보", "바위"]
           "🎉 승리!"
         else
           "😢 패배..."
         end

puts result
```

> Pattern Matching은 Chapter 13에서 자세히 다룹니다!

## 미니 실습: "가위바위보 한 판"

```ruby
choices = ["가위", "바위", "보"]
computer = choices.sample

print "가위/바위/보 중 하나를 입력: "
player = gets.chomp

puts "컴퓨터: #{computer}"

if player == computer
  puts "🤝 무승부!"
elsif (player == "가위" && computer == "보") ||
      (player == "바위" && computer == "가위") ||
      (player == "보" && computer == "바위")
  puts "🎉 승리!"
else
  puts "😢 패배..."
end
```

## 연습 문제

### 문제 1: HP 상태 표시

플레이어 HP에 따라 상태를 출력하세요:
- 80 이상: "최상"
- 50 이상: "양호"
- 20 이상: "위험"
- 20 미만: "치명적"

### 문제 2: 레벨 제한 아이템

아이템 사용에 레벨 제한이 있습니다:
- 플레이어 레벨: 15
- 아이템 필요 레벨: 10

레벨이 충분하면 "아이템을 사용합니다!", 부족하면 "레벨이 부족합니다!"를 출력하세요.

### 문제 3: 크리티컬 데미지

- 기본 공격력: 20
- 크리티컬 확률: 30% (`rand < 0.3`)
- 크리티컬 시 데미지 2배

삼항 연산자를 사용해 최종 데미지를 계산하고 출력하세요.

## 정리

| 개념 | 설명 | 예시 |
|------|------|------|
| if/elsif/else | 기본 조건문 | `if hp > 0 ... end` |
| unless | if의 반대 | `unless dead ...` |
| 비교 연산자 | `==`, `!=`, `<`, `>`, `<=`, `>=` | `hp == 100` |
| 논리 연산자 | `&&`, `\|\|`, `!` | `hp > 0 && mp > 0` |
| 후위 조건문 | 한 줄 조건문 | `puts "OK" if valid` |
| 삼항 연산자 | `조건 ? 참 : 거짓` | `hp > 0 ? "살아있음" : "죽음"` |
| case/when | 다중 조건 | `case x when ... end` |

## 다음 챕터

[Chapter 4: 반복문 — 던전 탐험 루프](../chapter04-loops/)
