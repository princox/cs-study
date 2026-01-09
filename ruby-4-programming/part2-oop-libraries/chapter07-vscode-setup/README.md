# Chapter 7: VS Code 셋업과 파일 기반 개발

## 학습 목표

- IRB에서 벗어나 `.rb` 파일로 개발한다
- VS Code + Ruby LSP 확장을 설치한다
- 터미널에서 `ruby 파일명.rb`로 실행한다
- `require_relative`로 여러 파일을 연결한다
- 디버깅 기초 (`p`, `pp`, `puts`)를 익힌다

## VS Code 설치

1. [code.visualstudio.com](https://code.visualstudio.com/) 방문
2. 운영체제에 맞는 버전 다운로드
3. 설치 후 실행

## Ruby 확장 설치

VS Code에서 `Cmd+Shift+X` (Mac) 또는 `Ctrl+Shift+X` (Windows)로 확장 패널 열기

### 권장 확장

1. **Ruby LSP** (Shopify) - 필수!
   - 코드 자동완성
   - 문법 오류 표시
   - 정의로 이동

2. **Ruby** (Peng Lv) - 추가 기능
   - 문법 하이라이팅 강화

## 첫 번째 Ruby 파일

### 파일 생성

1. 폴더 생성: `mkdir my_project && cd my_project`
2. VS Code로 열기: `code .`
3. 새 파일: `hello.rb`

```ruby
# hello.rb
puts "Hello from Ruby file!"
puts "현재 시간: #{Time.now}"
```

### 실행

터미널에서:
```bash
ruby hello.rb
```

## 프로젝트 구조

```
my_project/
├── main.rb          # 메인 진입점
├── lib/
│   ├── player.rb    # 플레이어 관련 코드
│   └── monster.rb   # 몬스터 관련 코드
└── data/
    └── items.yml    # 데이터 파일
```

## require_relative: 파일 연결

### player.rb

```ruby
# lib/player.rb
def create_player(name)
  {
    name: name,
    hp: 100,
    attack: 15
  }
end

def show_player(player)
  puts "#{player[:name]} - HP: #{player[:hp]}, ATK: #{player[:attack]}"
end
```

### main.rb

```ruby
# main.rb
require_relative 'lib/player'

hero = create_player("용사")
show_player(hero)
```

### 실행

```bash
ruby main.rb
```

## require vs require_relative

| 방식 | 용도 | 예시 |
|------|------|------|
| `require` | 설치된 gem 로드 | `require 'json'` |
| `require_relative` | 같은 프로젝트 파일 로드 | `require_relative 'lib/player'` |

```ruby
# 표준 라이브러리 / gem
require 'json'
require 'fileutils'

# 같은 프로젝트 파일
require_relative 'lib/player'
require_relative 'lib/monster'
```

## 디버깅 기초

### puts - 일반 출력

```ruby
name = "Ruby"
puts name  # => Ruby
```

### p - 디버깅 출력 (inspect)

```ruby
data = { name: "Ruby", version: "4.0" }
p data  # => {:name=>"Ruby", :version=>"4.0"}
```

### pp - Pretty Print

```ruby
require 'pp'

complex_data = {
  player: { name: "용사", stats: { hp: 100, mp: 50 } },
  inventory: [
    { name: "검", type: :weapon },
    { name: "포션", type: :potion }
  ]
}

pp complex_data
# 출력:
# {:player=>{:name=>"용사", :stats=>{:hp=>100, :mp=>50}},
#  :inventory=>
#   [{:name=>"검", :type=>:weapon},
#    {:name=>"포션", :type=>:potion}]}
```

### 디버깅 팁

```ruby
def calculate_damage(attacker, defender)
  p "attacker: #{attacker}"  # 디버깅 출력
  p "defender: #{defender}"

  damage = attacker[:attack] - defender[:defense]
  p "calculated damage: #{damage}"

  damage
end
```

## 미니 실습: 여러 파일로 분리하기

### 프로젝트 구조

```
mini_game/
├── main.rb
├── lib/
│   ├── player.rb
│   └── monster.rb
```

### lib/player.rb

```ruby
def create_player(name)
  {
    name: name,
    hp: 100,
    attack: 15
  }
end
```

### lib/monster.rb

```ruby
MONSTERS = [
  { name: "슬라임", hp: 30, attack: 5 },
  { name: "고블린", hp: 50, attack: 10 }
]

def random_monster
  MONSTERS.sample.dup
end
```

### main.rb

```ruby
require_relative 'lib/player'
require_relative 'lib/monster'

puts "=== 미니 게임 ==="

player = create_player("용사")
puts "플레이어: #{player[:name]}"

monster = random_monster
puts "몬스터 등장: #{monster[:name]}"
```

## 연습 문제

### 문제 1: 파일 분리

Part 1의 로그라이크 게임을 여러 파일로 분리해보세요:
- `game_data.rb` - MONSTERS, ITEMS 상수
- `battle.rb` - 전투 관련 메서드
- `player.rb` - 플레이어 관련 메서드
- `main.rb` - 메인 게임 루프

### 문제 2: 디버깅 연습

버그가 있는 코드를 찾아 수정하세요:

```ruby
def level_up(player)
  player[:level] + 1
  player[:hp] + 20
  puts "레벨 업! Lv.#{player[:level]}"
end

hero = { name: "용사", level: 1, hp: 100 }
level_up(hero)
p hero  # 왜 값이 안 변할까요?
```

## 정리

| 개념 | 설명 |
|------|------|
| `.rb` 파일 | Ruby 소스 코드 파일 |
| `ruby 파일명.rb` | 터미널에서 실행 |
| `require_relative` | 같은 프로젝트 파일 로드 |
| `require` | gem/표준 라이브러리 로드 |
| `p`, `pp` | 디버깅용 출력 |
| Ruby LSP | VS Code 확장 |

## 다음 챕터

[Chapter 8: 클래스와 객체 — 코드에 생명을 불어넣다](../chapter08-classes-objects/)
