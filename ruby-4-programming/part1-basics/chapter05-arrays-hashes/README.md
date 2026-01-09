# Chapter 5: 배열과 해시 — 인벤토리 시스템

## 학습 목표

- 배열(Array) 생성과 조작을 익힌다
- 해시(Hash) — 키-값 쌍으로 데이터 관리를 배운다
- 심볼(Symbol)과 문자열의 차이를 이해한다
- `each`, `map`, `select`, `find` 메서드를 활용한다
- **Numbered Parameters** 심화 활용법을 익힌다

## 배열 (Array)

배열은 **순서가 있는 데이터 목록**입니다.

### 배열 생성

```ruby
# 직접 생성
inventory = ["검", "방패", "포션"]

# 빈 배열
empty = []

# Array.new 사용
numbers = Array.new(5, 0)  # [0, 0, 0, 0, 0]
```

### 배열 접근

```ruby
inventory = ["검", "방패", "포션", "열쇠"]

puts inventory[0]   # => 검 (첫 번째)
puts inventory[2]   # => 포션 (세 번째)
puts inventory[-1]  # => 열쇠 (마지막)
puts inventory[-2]  # => 포션 (뒤에서 두 번째)

# 범위로 접근
puts inventory[0..2]  # => ["검", "방패", "포션"]
```

### 배열 조작

```ruby
inventory = ["검"]

# 추가
inventory.push("방패")       # 끝에 추가
inventory << "포션"          # << 도 끝에 추가 (더 Ruby스러움)
inventory.unshift("헬멧")    # 앞에 추가

puts inventory  # => ["헬멧", "검", "방패", "포션"]

# 제거
last = inventory.pop         # 마지막 제거 및 반환
first = inventory.shift      # 첫 번째 제거 및 반환
inventory.delete("방패")     # 특정 요소 제거

# 길이
puts inventory.length  # 또는 .size, .count
```

### 유용한 배열 메서드

```ruby
items = ["검", "방패", "포션", "검", "열쇠"]

items.include?("포션")  # => true (포함 여부)
items.index("방패")     # => 1 (인덱스 찾기)
items.count("검")       # => 2 (개수)
items.uniq              # => ["검", "방패", "포션", "열쇠"] (중복 제거)
items.sort              # 정렬
items.reverse           # 역순
items.shuffle           # 섞기
items.sample            # 랜덤 선택
items.first             # 첫 번째
items.last              # 마지막
```

## 해시 (Hash)

해시는 **키-값 쌍**으로 데이터를 저장합니다.

### 해시 생성

```ruby
# 화살표 문법 (오래된 방식)
player = { "name" => "용사", "hp" => 100, "attack" => 15 }

# 심볼 키 (권장)
player = { name: "용사", hp: 100, attack: 15 }

# 접근
puts player[:name]    # => 용사
puts player[:hp]      # => 100
```

### 해시 조작

```ruby
player = { name: "용사", hp: 100 }

# 추가/수정
player[:attack] = 15
player[:hp] = 80  # 기존 값 수정

# 삭제
player.delete(:attack)

# 키/값 목록
player.keys     # => [:name, :hp]
player.values   # => ["용사", 80]

# 존재 확인
player.key?(:hp)      # => true
player.has_key?(:mp)  # => false
```

## 심볼 (Symbol)

심볼은 **변경 불가능한 식별자**입니다.

```ruby
# 문자열 vs 심볼
"name".object_id  # 매번 다른 ID
"name".object_id  # 매번 다른 ID

:name.object_id   # 항상 같은 ID
:name.object_id   # 항상 같은 ID
```

### 심볼을 쓰는 이유

1. **메모리 효율**: 같은 심볼은 메모리에 한 번만 저장
2. **성능**: 비교가 빠름
3. **의도 표현**: "이건 식별자야"라는 의도를 명확히 함

```ruby
# 해시 키로 심볼 사용 (권장)
player = { name: "용사", hp: 100 }

# 문자열 키도 가능하지만 권장하지 않음
player2 = { "name" => "용사", "hp" => 100 }
```

## 반복 메서드

### each

```ruby
# 배열 순회
["검", "방패", "포션"].each do |item|
  puts "#{item}을(를) 발견했다!"
end

# 해시 순회
{ name: "용사", hp: 100 }.each do |key, value|
  puts "#{key}: #{value}"
end
```

### map (변환)

각 요소를 변환한 **새 배열**을 반환:

```ruby
numbers = [1, 2, 3, 4, 5]
doubled = numbers.map { |n| n * 2 }
puts doubled  # => [2, 4, 6, 8, 10]

# Numbered Parameter 사용
squared = numbers.map { _1 ** 2 }
puts squared  # => [1, 4, 9, 16, 25]
```

### select (필터링)

조건에 맞는 요소만 **선택**:

```ruby
numbers = [1, 2, 3, 4, 5, 6]
evens = numbers.select { |n| n.even? }
puts evens  # => [2, 4, 6]

# Numbered Parameter
odds = numbers.select { _1.odd? }
puts odds  # => [1, 3, 5]
```

### find (검색)

조건에 맞는 **첫 번째** 요소 반환:

```ruby
items = [
  { name: "검", type: :weapon },
  { name: "포션", type: :potion },
  { name: "방패", type: :armor }
]

potion = items.find { |item| item[:type] == :potion }
puts potion[:name]  # => 포션

# Numbered Parameter
weapon = items.find { _1[:type] == :weapon }
```

### reject (제외)

조건에 맞는 요소를 **제외**:

```ruby
numbers = [1, 2, 3, 4, 5]
without_evens = numbers.reject { _1.even? }
puts without_evens  # => [1, 3, 5]
```

## 인벤토리 시스템 예제

```ruby
# 인벤토리 시스템
inventory = []

# 아이템 획득
inventory << { name: "체력 포션", type: :potion, effect: 30 }
inventory << { name: "녹슨 검", type: :weapon, attack: 5 }
inventory << { name: "가죽 갑옷", type: :armor, defense: 3 }

# 인벤토리 출력 (Numbered Parameter 활용)
puts "📦 인벤토리:"
inventory.each.with_index(1) { puts "  #{_1}. #{_2[:name]}" }

# 포션만 필터링
potions = inventory.select { _1[:type] == :potion }
puts "\n🧪 포션 목록: #{potions.map { _1[:name] }.join(', ')}"

# 무기 찾기
weapon = inventory.find { _1[:type] == :weapon }
puts "\n⚔️ 장착 가능한 무기: #{weapon[:name]} (ATK +#{weapon[:attack]})"
```

## 미니 실습: "상점 시스템"

```ruby
shop = {
  "체력 포션" => { price: 50, effect: "+30 HP" },
  "마나 포션" => { price: 40, effect: "+20 MP" },
  "강철 검"   => { price: 200, effect: "+15 ATK" }
}

player_gold = 150

puts "🏪 상점에 오신 것을 환영합니다!"
puts "💰 소지금: #{player_gold}G\n\n"

shop.each do |name, info|
  status = player_gold >= info[:price] ? "구매 가능" : "금액 부족"
  puts "  #{name} - #{info[:price]}G (#{info[:effect]}) [#{status}]"
end
```

## 연습 문제

### 문제 1: 인벤토리 필터링

다음 인벤토리에서:
```ruby
inventory = [
  { name: "체력 포션", type: :potion },
  { name: "마나 포션", type: :potion },
  { name: "검", type: :weapon },
  { name: "방패", type: :armor }
]
```
- 모든 포션만 추출하세요
- 포션이 아닌 아이템만 추출하세요

### 문제 2: 점수 계산

```ruby
scores = [85, 90, 78, 92, 88]
```
- 평균 점수를 계산하세요
- 90점 이상인 점수만 추출하세요
- 각 점수에 5점 보너스를 추가한 새 배열을 만드세요

### 문제 3: 캐릭터 스탯 관리

해시로 캐릭터를 만들고:
1. 레벨업 시 HP +20, ATK +5 적용
2. 포션 사용 시 HP +30 (최대 HP 초과 불가)
3. 현재 상태 출력

## 정리

| 개념 | 설명 | 예시 |
|------|------|------|
| Array | 순서 있는 목록 | `[1, 2, 3]` |
| Hash | 키-값 쌍 | `{ name: "용사" }` |
| Symbol | 불변 식별자 | `:name` |
| `<<` | 배열에 추가 | `arr << item` |
| `each` | 순회 | `arr.each { \|x\| ... }` |
| `map` | 변환 | `arr.map { \|x\| x * 2 }` |
| `select` | 필터링 | `arr.select { \|x\| x > 0 }` |
| `find` | 검색 | `arr.find { \|x\| x == target }` |
| `_1`, `_2` | Numbered Params | `{ puts _1 }` |

## 다음 챕터

[Chapter 6: 메서드 — 반복되는 코드를 함수로!](../chapter06-methods/)
