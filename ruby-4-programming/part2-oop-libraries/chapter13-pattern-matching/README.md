# Chapter 13: Pattern Matching — 데이터를 우아하게 다루기

## 학습 목표

- `case...in` 문법을 익힌다
- 배열 패턴 매칭을 사용한다
- 해시 패턴 매칭을 사용한다
- 가드 조건 (`if`)을 활용한다
- 변수 바인딩을 이해한다

## Pattern Matching이란?

데이터의 **구조와 값**을 동시에 검사하고 분해하는 기능입니다.
Ruby 3.0에서 정식 도입, Ruby 4.0에서 완전 지원됩니다.

## 기본 문법: case...in

```ruby
data = { name: "Ruby", version: "4.0" }

case data
in { name: "Ruby", version: v }
  puts "Ruby 버전: #{v}"
in { name: "Python", version: v }
  puts "Python 버전: #{v}"
else
  puts "알 수 없는 언어"
end
# => Ruby 버전: 4.0
```

## 배열 패턴 매칭

### 기본

```ruby
def describe(list)
  case list
  in []
    "빈 배열"
  in [single]
    "단일 요소: #{single}"
  in [first, second]
    "두 요소: #{first}, #{second}"
  in [first, *rest]
    "첫 요소: #{first}, 나머지: #{rest}"
  end
end

puts describe([])           # => 빈 배열
puts describe([1])          # => 단일 요소: 1
puts describe([1, 2])       # => 두 요소: 1, 2
puts describe([1, 2, 3, 4]) # => 첫 요소: 1, 나머지: [2, 3, 4]
```

### 스플랫 연산자 (*)

```ruby
case [1, 2, 3, 4, 5]
in [first, *middle, last]
  puts "처음: #{first}"
  puts "중간: #{middle}"
  puts "마지막: #{last}"
end
# 처음: 1
# 중간: [2, 3, 4]
# 마지막: 5
```

## 해시 패턴 매칭

### 기본

```ruby
user = { name: "Alice", age: 25, city: "Seoul" }

case user
in { name: "Alice", age: age }
  puts "Alice의 나이: #{age}"
in { name: name, age: age }
  puts "#{name}의 나이: #{age}"
end
```

### 부분 매칭

해시는 **지정한 키만** 매칭하면 됩니다 (다른 키는 무시):

```ruby
data = { name: "Ruby", version: "4.0", type: "language" }

case data
in { name: n, version: v }
  puts "#{n} #{v}"  # type은 무시됨
end
```

### 중첩 구조

```ruby
response = {
  status: "success",
  data: {
    user: { name: "Alice", email: "alice@example.com" }
  }
}

case response
in { status: "success", data: { user: { name: n, email: e } } }
  puts "사용자: #{n} (#{e})"
in { status: "error", message: m }
  puts "에러: #{m}"
end
```

## 가드 조건 (if)

패턴 뒤에 조건을 추가할 수 있습니다:

```ruby
def check_age(person)
  case person
  in { name:, age: } if age >= 18
    "#{name}은(는) 성인입니다"
  in { name:, age: }
    "#{name}은(는) 미성년자입니다"
  end
end

puts check_age({ name: "Alice", age: 25 })  # 성인
puts check_age({ name: "Bob", age: 15 })    # 미성년자
```

## 대체 패턴 (|)

여러 패턴 중 하나와 매칭:

```ruby
def check_status(code)
  case code
  in 200 | 201 | 204
    "성공"
  in 400 | 401 | 403 | 404
    "클라이언트 에러"
  in 500 | 502 | 503
    "서버 에러"
  end
end

puts check_status(200)  # => 성공
puts check_status(404)  # => 클라이언트 에러
```

## API 응답 처리 예제

```ruby
def parse_api_response(response)
  case response
  in { status: "success", data: { users: users } }
    puts "사용자 #{users.length}명 발견"
    users.each { puts "  - #{_1[:name]}" }

  in { status: "success", data: { user: { name:, email: } } }
    puts "단일 사용자: #{name} (#{email})"

  in { status: "error", error: { code:, message: } }
    puts "에러 #{code}: #{message}"

  in { status: "error", message: }
    puts "에러: #{message}"

  else
    puts "알 수 없는 응답 형식"
  end
end

# 테스트
parse_api_response({
  status: "success",
  data: {
    users: [
      { name: "Alice" },
      { name: "Bob" }
    ]
  }
})

parse_api_response({
  status: "error",
  error: { code: 404, message: "Not Found" }
})
```

## 실습: JSON 데이터 정제기

```ruby
def normalize_user(raw_data)
  case raw_data
  in { results: [{ name: { first:, last: }, email:, location: { country: } }] }
    {
      full_name: "#{first} #{last}",
      email: email,
      country: country
    }
  in { error: message }
    { error: message }
  else
    { error: "파싱 실패" }
  end
end

# 테스트
raw = {
  results: [{
    name: { first: "John", last: "Doe" },
    email: "john@example.com",
    location: { country: "USA" }
  }]
}

p normalize_user(raw)
# => {:full_name=>"John Doe", :email=>"john@example.com", :country=>"USA"}
```

## 변수 바인딩

패턴에서 추출한 값을 변수에 바인딩할 수 있습니다:

```ruby
# 축약 문법 (키 이름 = 변수 이름)
case { name: "Alice", age: 25 }
in { name:, age: }  # name: name, age: age의 축약
  puts "#{name}, #{age}세"
end

# 다른 이름으로 바인딩
case { name: "Alice", age: 25 }
in { name: user_name, age: user_age }
  puts "#{user_name}, #{user_age}세"
end
```

## 게임 데이터 처리 예제

```ruby
def process_game_event(event)
  case event
  in { type: "battle", result: "victory", rewards: { exp:, gold: } }
    puts "🎉 전투 승리! +#{exp} EXP, +#{gold} Gold"

  in { type: "battle", result: "defeat" }
    puts "💀 전투 패배..."

  in { type: "level_up", new_level:, stats: { hp:, attack: } }
    puts "🎊 레벨 #{new_level} 달성! HP +#{hp}, ATK +#{attack}"

  in { type: "item", action: "acquire", item: { name:, type: :weapon, attack: } }
    puts "⚔️ #{name} 획득! (ATK +#{attack})"

  in { type: "item", action: "acquire", item: { name:, type: :potion, effect: } }
    puts "🧪 #{name} 획득! (HP +#{effect})"

  in { type: "item", action: "use", item: { name: } }
    puts "✨ #{name} 사용!"

  else
    puts "알 수 없는 이벤트"
  end
end

# 테스트
process_game_event({
  type: "battle",
  result: "victory",
  rewards: { exp: 50, gold: 100 }
})

process_game_event({
  type: "level_up",
  new_level: 5,
  stats: { hp: 20, attack: 5 }
})

process_game_event({
  type: "item",
  action: "acquire",
  item: { name: "철검", type: :weapon, attack: 15 }
})
```

## 연습 문제

### 문제 1: 좌표 처리

```ruby
# 다양한 형태의 좌표 데이터를 처리하세요
# [x, y], {x: _, y: _}, {lat: _, lng: _}
```

### 문제 2: HTTP 응답 분류

상태 코드에 따라 응답을 분류하는 함수를 만드세요.

### 문제 3: 설정 파일 파싱

중첩된 설정 데이터에서 특정 값을 추출하세요.

## 정리

| 개념 | 설명 | 예시 |
|------|------|------|
| case...in | 패턴 매칭 문법 | `case data in {...}` |
| 배열 패턴 | 배열 구조 매칭 | `[first, *rest]` |
| 해시 패턴 | 해시 구조 매칭 | `{ name:, age: }` |
| 가드 조건 | 추가 조건 | `in {...} if cond` |
| 대체 패턴 | OR 조건 | `200 \| 201` |
| 변수 바인딩 | 값 추출 | `{ name: n }` |

## 다음: Part 2 메인 프로젝트

[실시간 정보 수집기](../project-info-collector/)

Part 2에서 배운 모든 개념을 통합한 CLI 앱을 만들어봅시다!
