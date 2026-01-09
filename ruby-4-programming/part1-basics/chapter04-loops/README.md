# Chapter 4: 반복문 — 던전 탐험 루프

## 학습 목표

- `while`, `until` 루프를 사용한다
- `loop do ... break` 패턴을 이해한다
- `times`, `each`, `upto`, `downto` 메서드를 활용한다
- **Numbered Parameters** (`_1`, `_2`)를 사용한다

## while 루프

조건이 **참인 동안** 반복합니다:

```ruby
count = 1

while count <= 5
  puts "카운트: #{count}"
  count += 1
end
# 출력: 1, 2, 3, 4, 5
```

### 게임에서의 활용

```ruby
monster_hp = 50

while monster_hp > 0
  damage = rand(10..20)
  monster_hp -= damage
  puts "⚔️ #{damage} 데미지! 남은 HP: #{[monster_hp, 0].max}"
end

puts "🎉 몬스터 처치!"
```

## until 루프

조건이 **거짓인 동안** 반복합니다 (while의 반대):

```ruby
count = 1

until count > 5
  puts "카운트: #{count}"
  count += 1
end
```

```ruby
# 게임 오버가 될 때까지 반복
game_over = false

until game_over
  # 게임 로직...
  game_over = true if player_hp <= 0
end
```

## loop do ... break

무한 루프를 만들고 `break`로 탈출합니다:

```ruby
loop do
  print "계속할까요? (y/n): "
  answer = gets.chomp

  break if answer == "n"
  puts "계속합니다..."
end

puts "종료!"
```

### 전투 시스템 예시

```ruby
monster_hp = 50

puts "👹 몬스터 등장! HP: #{monster_hp}"

loop do
  damage = rand(10..20)
  monster_hp -= damage
  puts "⚔️ #{damage} 데미지! 몬스터 HP: #{[monster_hp, 0].max}"

  break if monster_hp <= 0
  sleep 0.5  # 0.5초 대기 (긴장감!)
end

puts "🎉 몬스터 처치!"
```

## times: 지정 횟수 반복

```ruby
5.times do
  puts "안녕!"
end
# "안녕!"이 5번 출력

# 인덱스 사용 (0부터 시작)
3.times do |i|
  puts "#{i}번째 반복"
end
# 0번째 반복, 1번째 반복, 2번째 반복
```

### 한 줄로 작성

```ruby
5.times { puts "짧은 코드!" }

# 인덱스 포함
3.times { |i| puts "#{i}번" }
```

## each: 컬렉션 순회

배열의 각 요소를 순회합니다:

```ruby
monsters = ["슬라임", "고블린", "오크"]

monsters.each do |monster|
  puts "#{monster}이(가) 나타났다!"
end
```

### 해시 순회

```ruby
player = { name: "용사", hp: 100, attack: 15 }

player.each do |key, value|
  puts "#{key}: #{value}"
end
```

## upto / downto

숫자 범위를 순회합니다:

```ruby
# 1부터 5까지
1.upto(5) do |n|
  puts n
end

# 5부터 1까지 (카운트다운)
5.downto(1) do |n|
  puts "#{n}..."
end
puts "발사!"
```

## Numbered Parameters (_1, _2)

Ruby 2.7+에서 블록 매개변수를 간단히 표현할 수 있습니다:

```ruby
# 기존 방식
[1, 2, 3].each { |n| puts n * 2 }

# Numbered Parameters 사용
[1, 2, 3].each { puts _1 * 2 }

# 여러 매개변수
{ a: 1, b: 2 }.each { puts "#{_1}: #{_2}" }
```

### 실용적인 예시

```ruby
# 주사위 5번 굴리기
puts "🎲 주사위 5번 굴리기:"
5.times { puts "  결과: #{rand(1..6)}" }

# 합계 구하기
rolls = 5.times.map { rand(1..6) }
puts "결과: #{rolls.join(', ')}"
puts "합계: #{rolls.sum}"
```

## 루프 제어: break, next, redo

### break: 루프 탈출

```ruby
(1..10).each do |n|
  break if n > 5
  puts n
end
# 1, 2, 3, 4, 5만 출력
```

### next: 다음 반복으로 건너뛰기

```ruby
(1..5).each do |n|
  next if n == 3  # 3은 건너뜀
  puts n
end
# 1, 2, 4, 5 출력
```

### redo: 현재 반복 다시 실행

```ruby
count = 0
(1..3).each do |n|
  count += 1
  redo if count == 2 && n == 1  # 조건 충족 시 다시 실행
  puts "n=#{n}, count=#{count}"
end
```

## 미니 실습: "연속 주사위 굴리기"

```ruby
puts "🎲 주사위를 굴립니다!"
puts "목표: 6이 나올 때까지 굴리기\n\n"

attempt = 0

loop do
  attempt += 1
  result = rand(1..6)

  print "#{attempt}번째 시도: #{result}"

  if result == 6
    puts " 🎉 성공!"
    break
  else
    puts " 다시..."
  end
end

puts "\n총 #{attempt}번 만에 성공!"
```

## 연습 문제

### 문제 1: 카운트다운

10부터 1까지 카운트다운하고 "발사!"를 출력하세요.
(`downto` 사용)

### 문제 2: 구구단

특정 단의 구구단을 출력하세요.
예: 7단 → "7 x 1 = 7" ~ "7 x 9 = 63"

### 문제 3: HP 회복 시뮬레이션

- 현재 HP: 30
- 최대 HP: 100
- 매 턴마다 10씩 회복
- 최대 HP에 도달하면 종료

각 턴마다 현재 HP를 출력하세요.

### 문제 4: 보물 찾기

1~10 중 랜덤 숫자가 보물 위치입니다.
사용자가 맞출 때까지 반복하고, 시도 횟수를 출력하세요.

## 정리

| 개념 | 설명 | 예시 |
|------|------|------|
| while | 조건이 참인 동안 반복 | `while hp > 0 ... end` |
| until | 조건이 거짓인 동안 반복 | `until game_over ...` |
| loop | 무한 루프 + break | `loop do ... break end` |
| times | N번 반복 | `5.times { ... }` |
| each | 컬렉션 순회 | `arr.each { \|x\| ... }` |
| upto/downto | 숫자 범위 순회 | `1.upto(5) { ... }` |
| _1, _2 | Numbered Parameters | `{ puts _1 }` |
| break | 루프 탈출 | `break if done` |
| next | 다음 반복으로 | `next if skip` |

## 다음 챕터

[Chapter 5: 배열과 해시 — 인벤토리 시스템](../chapter05-arrays-hashes/)
