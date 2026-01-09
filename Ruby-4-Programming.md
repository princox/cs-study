# 💎 Ruby 4.0 프로그래밍 입문: "재미있게 배우는 진짜 코딩"

> **대상:** Rails 학습 전 단계의 완전 초심자
> **버전:** Ruby 4.0 (2025년 12월 25일 릴리즈)
> **철학:** "문법 암기 → 지루함 → 포기"의 악순환을 끊고, 매 챕터마다 **"와, 이게 되네!"** 순간을 경험한다.

-----

## 커리큘럼 전체 구조

|Part      |주제            |핵심 프로젝트         |소요 시간|
|----------|--------------|----------------|-----|
|**Part 1**|기초 문법 & 로직    |🕹️ 텍스트 로그라이크 게임  |3주   |
|**Part 2**|OOP & 외부 라이브러리|🌐 나만의 실시간 정보 수집기|3주   |
|**Part 3**|GUI & 시스템 제어  |🖥️ 스마트 데스크탑 클리너  |2주   |

-----

# [Part 1] 🎮 Ruby와의 첫 만남: 게임으로 배우는 기초

**목표:**

- Ruby의 기본 문법을 **게임 만들기**라는 맥락 속에서 자연스럽게 익힌다.
- 변수, 조건문, 반복문, 배열/해시를 "왜 필요한지" 체감하며 배운다.
- 최종적으로 **턴제 로그라이크 미니 게임**을 완성한다.

-----

## Chapter 1: Ruby 설치와 첫 대화 (IRB)

**핵심 내용:**

- Ruby 4.0 설치 (rbenv 또는 공식 인스톨러)
- IRB(Interactive Ruby) 실행 — 코드를 치면 즉시 결과가 나오는 마법의 공간
- `puts`, `print`, `p`의 차이 이해
- 문자열과 숫자의 기본 연산

```ruby
# IRB에서 바로 실행해보세요!
puts "안녕, Ruby 4.0! 🎉"
puts 2 + 2
puts "Ruby" * 3  # => "RubyRubyRuby"
```

**💡 미니 실습: "운세 뽑기 한 줄 코드"**

```ruby
puts ["대길", "중길", "소길", "흉"].sample
```

> 이 한 줄로 Ruby의 매력을 느껴보세요. 배열 + 메서드 체이닝이 이렇게 직관적입니다!

-----

## Chapter 2: 변수 — 게임 캐릭터의 스탯 만들기

**핵심 내용:**

- 변수 선언과 할당 (타입 선언 불필요!)
- 변수 명명 규칙 (스네이크_케이스)
- 문자열 보간(interpolation) `#{}`
- Ruby 4.0의 `Set` — 이제 기본 내장! (`require 'set'` 불필요)

```ruby
# 플레이어 캐릭터 스탯
player_name = "용사"
player_hp = 100
player_attack = 15
player_gold = 0

puts "#{player_name}의 HP: #{player_hp}, 공격력: #{player_attack}"
```

**💡 미니 실습: "캐릭터 생성기"**

```ruby
print "당신의 이름을 입력하세요: "
name = gets.chomp

player = {
  name: name,
  hp: rand(80..120),      # 랜덤 HP
  attack: rand(10..20),   # 랜덤 공격력
  skills: Set["베기", "방어"]  # Ruby 4.0: Set이 기본 내장!
}

puts "🎮 #{player[:name]} 탄생!"
puts "   HP: #{player[:hp]} | ATK: #{player[:attack]}"
puts "   스킬: #{player[:skills].to_a.join(', ')}"
```

-----

## Chapter 3: 조건문 — 전투의 승패를 가르다

**핵심 내용:**

- `if`, `elsif`, `else`, `unless`
- 비교 연산자 (`==`, `!=`, `<`, `>`, `<=`, `>=`)
- 논리 연산자 (`&&`, `||`, `!`)
- Ruby 4.0의 새 문법: 줄 시작 논리 연산자
- 삼항 연산자와 후위 조건문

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

# 후위 조건문 (Ruby스러운 표현)
puts "크리티컬!" if rand < 0.2
```

**💡 미니 실습: "가위바위보 한 판"**

```ruby
choices = ["가위", "바위", "보"]
computer = choices.sample

print "가위/바위/보 중 하나를 입력: "
player = gets.chomp

puts "컴퓨터: #{computer}"

result = case [player, computer]
         in [a, a]                          # 같으면 무승부
           "🤝 무승부!"
         in ["가위", "보"] | ["바위", "가위"] | ["보", "바위"]
           "🎉 승리!"
         else
           "😢 패배..."
         end

puts result
```

> **Pattern Matching**(`case...in`)을 맛보기로 사용! 조건문의 새로운 세계.

-----

## Chapter 4: 반복문 — 던전 탐험 루프

**핵심 내용:**

- `while`, `until` 루프
- `loop do ... break` 패턴
- `times`, `each`, `upto`, `downto`
- Ruby 4.0에서도 여전히 강력한 **Numbered Parameters** (`_1`, `_2`)

```ruby
# 몬스터와 전투 루프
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

**💡 미니 실습: "연속 주사위 굴리기"**

```ruby
# Numbered Parameter (_1) 활용
puts "🎲 주사위 5번 굴리기:"
5.times { puts "  결과: #{rand(1..6)}" }

# 합계 구하기
rolls = 5.times.map { rand(1..6) }
puts "결과: #{rolls.join(', ')}"
puts "합계: #{rolls.sum}"
```

-----

## Chapter 5: 배열과 해시 — 인벤토리 시스템

**핵심 내용:**

- 배열(Array) 생성과 조작 (`push`, `pop`, `shift`, `<<`)
- 해시(Hash) — 키-값 쌍으로 데이터 관리
- 심볼(Symbol)과 문자열의 차이
- `each`, `map`, `select`, `find` 메서드
- **Numbered Parameters** 심화 활용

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
```

**💡 미니 실습: "상점 시스템"**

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

-----

## Chapter 6: 메서드 — 반복되는 코드를 함수로!

**핵심 내용:**

- 메서드 정의 (`def...end`)
- 매개변수와 반환값
- 기본값 매개변수, 키워드 매개변수
- `return`의 생략 (마지막 표현식이 자동 반환)

```ruby
# 전투 시스템을 메서드로 분리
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

**💡 미니 실습: "레벨업 시스템"**

```ruby
def level_up!(character)
  character[:level] += 1
  character[:hp] += 20
  character[:attack] += 5

  puts "🎊 레벨 업! Lv.#{character[:level]}"
  puts "   HP +20 → #{character[:hp]}"
  puts "   ATK +5 → #{character[:attack]}"
end

hero = { name: "용사", level: 1, hp: 100, attack: 15, exp: 0 }

# 경험치 100 획득 시 레벨업
hero[:exp] += 100
level_up!(hero) if hero[:exp] >= 100
```

-----

## 🚀 메인 프로젝트: 텍스트 로그라이크 미니 게임

### 프로젝트 개요

플레이어가 던전을 탐험하며 랜덤 몬스터와 전투하고, 아이템을 수집하며, 최종 보스를 처치하는 **턴제 RPG 게임**을 만듭니다.

### 구현 기능

1. **캐릭터 생성**: 이름 입력, 랜덤 스탯 부여
1. **던전 탐험**: 매 턴마다 랜덤 이벤트 (몬스터/보물/함정/상점)
1. **전투 시스템**: HP, 공격, 방어, 도망 선택지
1. **인벤토리**: 포션 사용, 장비 착용
1. **보스전**: 5층마다 보스 등장
1. **게임 오버/클리어**: 결과 리포트 출력

### 핵심 코드 구조

```ruby
#!/usr/bin/env ruby
# 🎮 Ruby Roguelike Mini Game
# Ruby 4.0 기준

# ===== 게임 데이터 =====
MONSTERS = [
  { name: "슬라임", hp: 30, attack: 5, exp: 10, gold: 5 },
  { name: "고블린", hp: 50, attack: 10, exp: 20, gold: 15 },
  { name: "오크", hp: 80, attack: 15, exp: 35, gold: 30 },
  { name: "🔥 불의 드래곤 (BOSS)", hp: 200, attack: 25, exp: 100, gold: 100 }
]

ITEMS = [
  { name: "체력 포션", type: :potion, effect: 30 },
  { name: "대형 체력 포션", type: :potion, effect: 60 },
  { name: "공격력 부스터", type: :buff, effect: 5 }
]

# ===== 헬퍼 메서드 =====
def clear_screen
  system("clear") || system("cls")
end

def press_enter
  print "\n[Enter를 눌러 계속...]"
  gets
end

def create_character
  print "🧙 당신의 이름을 입력하세요: "
  name = gets.chomp
  name = "이름없는 용사" if name.empty?

  {
    name: name,
    level: 1,
    hp: 100,
    max_hp: 100,
    attack: 15 + rand(0..5),
    defense: 5 + rand(0..3),
    exp: 0,
    gold: 50,
    inventory: [],
    floor: 1
  }
end

def show_status(player)
  puts "=" * 40
  puts "#{player[:name]} | Lv.#{player[:level]} | #{player[:floor]}층"
  puts "HP: #{player[:hp]}/#{player[:max_hp]} | ATK: #{player[:attack]} | DEF: #{player[:defense]}"
  puts "EXP: #{player[:exp]}/100 | 💰 #{player[:gold]}G"
  puts "📦 아이템: #{player[:inventory].size}개"
  puts "=" * 40
end

def battle(player, monster)
  monster = monster.dup  # 원본 보존

  puts "\n👹 #{monster[:name]} 등장! (HP: #{monster[:hp]})"

  loop do
    puts "\n[1] 공격  [2] 포션 사용  [3] 도망"
    print "선택: "

    case gets.chomp
    when "1"
      # 플레이어 공격
      damage = [player[:attack] - rand(0..3), 1].max
      is_critical = rand < 0.15
      damage *= 2 if is_critical
      monster[:hp] -= damage

      print is_critical ? "💥 크리티컬! " : "⚔️ "
      puts "#{damage} 데미지! (적 HP: #{[monster[:hp], 0].max})"

      break if monster[:hp] <= 0

      # 몬스터 반격
      enemy_damage = [monster[:attack] - player[:defense] + rand(-2..2), 1].max
      player[:hp] -= enemy_damage
      puts "🔥 #{monster[:name]}의 반격! #{enemy_damage} 데미지! (내 HP: #{[player[:hp], 0].max})"

      return :defeat if player[:hp] <= 0

    when "2"
      potion = player[:inventory].find { _1[:type] == :potion }
      if potion
        player[:inventory].delete(potion)
        player[:hp] = [player[:hp] + potion[:effect], player[:max_hp]].min
        puts "🧪 #{potion[:name]} 사용! HP가 #{potion[:effect]} 회복! (현재: #{player[:hp]})"
      else
        puts "❌ 사용할 포션이 없습니다!"
      end

    when "3"
      if rand < 0.6
        puts "🏃 도망 성공!"
        return :escape
      else
        puts "❌ 도망 실패!"
        enemy_damage = [monster[:attack] - player[:defense], 1].max
        player[:hp] -= enemy_damage
        puts "🔥 #{monster[:name]}의 공격! #{enemy_damage} 데미지!"
        return :defeat if player[:hp] <= 0
      end
    end
  end

  # 승리 처리
  puts "\n🎉 #{monster[:name]} 처치!"
  player[:exp] += monster[:exp]
  player[:gold] += monster[:gold]
  puts "   +#{monster[:exp]} EXP, +#{monster[:gold]} Gold"

  # 레벨업 체크
  if player[:exp] >= 100
    player[:exp] -= 100
    player[:level] += 1
    player[:max_hp] += 20
    player[:hp] = player[:max_hp]
    player[:attack] += 5
    player[:defense] += 2
    puts "\n🎊 레벨 업! Lv.#{player[:level]}!"
  end

  :victory
end

def explore(player)
  events = [:monster, :monster, :treasure, :trap, :rest, :shop]
  event = (player[:floor] % 5 == 0) ? :boss : events.sample

  case event
  when :monster
    monster = MONSTERS[0..2].sample
    battle(player, monster)

  when :boss
    puts "\n⚠️ 보스 층입니다!"
    result = battle(player, MONSTERS.last)
    if result == :victory
      puts "\n🏆 보스 처치! 다음 구역으로 이동합니다."
    end
    result

  when :treasure
    item = ITEMS.sample
    puts "\n💎 보물 상자 발견! #{item[:name]} 획득!"
    player[:inventory] << item
    :continue

  when :trap
    damage = rand(5..15)
    player[:hp] -= damage
    puts "\n💀 함정! #{damage} 데미지를 받았습니다!"
    player[:hp] <= 0 ? :defeat : :continue

  when :rest
    heal = rand(10..25)
    player[:hp] = [player[:hp] + heal, player[:max_hp]].min
    puts "\n🏕️ 휴식 공간 발견! HP #{heal} 회복!"
    :continue

  when :shop
    puts "\n🏪 상인을 만났습니다!"
    puts "   [1] 체력 포션 (30G)  [2] 떠난다"
    if gets.chomp == "1" && player[:gold] >= 30
      player[:gold] -= 30
      player[:inventory] << ITEMS[0]
      puts "   체력 포션 구매!"
    end
    :continue
  end
end

# ===== 메인 게임 루프 =====
def main
  clear_screen
  puts "=" * 40
  puts "   🎮 RUBY ROGUELIKE ADVENTURE 🎮"
  puts "        ~ Ruby 4.0 Edition ~"
  puts "=" * 40
  puts "\n던전의 최하층까지 내려가 보물을 찾으세요!"
  press_enter

  player = create_character
  game_over = false

  until game_over
    clear_screen
    show_status(player)

    puts "\n🚪 #{player[:floor]}층 탐험 중..."
    puts "[1] 탐험하기  [2] 인벤토리  [3] 게임 종료"
    print "선택: "

    case gets.chomp
    when "1"
      result = explore(player)

      case result
      when :defeat
        puts "\n💀 Game Over..."
        puts "도달 층수: #{player[:floor]}층"
        game_over = true
      when :victory, :continue, :escape
        player[:floor] += 1 unless result == :escape

        if player[:floor] > 10
          puts "\n🏆 축하합니다! 던전을 클리어했습니다!"
          puts "최종 레벨: #{player[:level]}"
          puts "획득 골드: #{player[:gold]}G"
          game_over = true
        end
      end
      press_enter unless game_over

    when "2"
      puts "\n📦 인벤토리:"
      if player[:inventory].empty?
        puts "   (비어있음)"
      else
        player[:inventory].each.with_index(1) do |item, i|
          puts "   #{i}. #{item[:name]}"
        end
      end
      press_enter

    when "3"
      puts "게임을 종료합니다."
      game_over = true
    end
  end

  puts "\n플레이해 주셔서 감사합니다! 💎"
end

# 게임 시작
main
```

### 기대 효과

- Part 1에서 배운 **모든 개념**이 하나의 게임에 통합
- "내가 만든 게임"이라는 성취감으로 다음 단계 학습 동기 부여
- 코드를 확장하고 싶은 욕구 자극 (새 몬스터/아이템 추가 등)

-----

# [Part 2] 🌐 외부 세계와 연결: 라이브러리와 OOP

**목표:**

- **객체지향 프로그래밍(OOP)**의 핵심 개념을 실습을 통해 체득한다.
- **Bundler**와 **Gem** 생태계를 활용하여 외부 라이브러리를 사용한다.
- HTTP 요청과 웹 데이터 파싱을 이해하고 **실시간 정보 수집기**를 만든다.

-----

## Chapter 7: VS Code 셋업과 파일 기반 개발

**핵심 내용:**

- IRB에서 벗어나 `.rb` 파일로 개발하기
- VS Code + Ruby LSP 확장 설치
- 터미널에서 `ruby 파일명.rb` 실행
- 디버깅 기초 (`p`, `pp`, `puts` 활용)

**💡 미니 실습: "여러 파일로 분리하기"**

```
my_project/
├── main.rb
├── player.rb
└── monster.rb
```

```ruby
# player.rb
def create_player(name)
  { name: name, hp: 100 }
end

# main.rb
require_relative 'player'

hero = create_player("용사")
puts hero
```

-----

## Chapter 8: 클래스와 객체 — 코드에 생명을 불어넣다

**핵심 내용:**

- 클래스 정의 (`class...end`)
- `initialize` 생성자와 인스턴스 변수 (`@`)
- `attr_reader`, `attr_writer`, `attr_accessor`
- 인스턴스 메서드와 `self`
- Ruby 4.0의 `instance_variables_to_inspect` (디버깅 개선)

```ruby
class Monster
  attr_reader :name, :hp, :attack

  def initialize(name, hp, attack)
    @name = name
    @hp = hp
    @max_hp = hp
    @attack = attack
  end

  def alive?
    @hp > 0
  end

  def take_damage(amount)
    @hp = [0, @hp - amount].max
    puts "#{@name}이(가) #{amount} 데미지를 받았다! (HP: #{@hp}/#{@max_hp})"
  end

  # Ruby 4.0: inspect 출력 커스터마이징
  def instance_variables_to_inspect
    [:@name, :@hp]  # @max_hp, @attack은 숨김
  end
end

goblin = Monster.new("고블린", 50, 10)
goblin.take_damage(15)
p goblin  # => #<Monster @name="고블린" @hp=35>
```

**💡 미니 실습: "캐릭터 클래스 리팩토링"**

```ruby
class Character
  attr_accessor :name, :hp, :attack

  def initialize(name:, hp: 100, attack: 10)
    @name = name
    @hp = hp
    @attack = attack
  end

  def attack!(target)
    damage = @attack + rand(-3..3)
    target.hp -= damage
    puts "#{@name}의 공격! #{target.name}에게 #{damage} 데미지!"
  end

  def to_s
    "#{@name} (HP: #{@hp}, ATK: #{@attack})"
  end
end

hero = Character.new(name: "용사", hp: 120, attack: 15)
slime = Character.new(name: "슬라임", hp: 30, attack: 5)

puts hero
hero.attack!(slime)
puts slime
```

-----

## Chapter 9: 상속과 모듈 — 코드 재사용의 기술

**핵심 내용:**

- 클래스 상속 (`<`)
- `super` 키워드로 부모 메서드 호출
- 모듈(Module)과 믹스인(Mixin)
- `include` vs `extend`
- 네임스페이스로서의 모듈

```ruby
# 공통 행동을 모듈로 분리
module Attackable
  def attack!(target)
    damage = calculate_damage
    target.take_damage(damage)
    puts "#{self.name}의 공격! #{damage} 데미지!"
  end

  private

  def calculate_damage
    @attack + rand(-2..2)
  end
end

module Healable
  def heal(amount)
    @hp = [@hp + amount, @max_hp].min
    puts "#{@name}의 HP가 #{amount} 회복! (#{@hp}/#{@max_hp})"
  end
end

class Player
  include Attackable
  include Healable

  attr_reader :name, :hp, :attack

  def initialize(name)
    @name = name
    @hp = @max_hp = 100
    @attack = 15
  end

  def take_damage(amount)
    @hp -= amount
  end
end

hero = Player.new("용사")
hero.heal(20)
```

**💡 미니 실습: "직업 시스템"**

```ruby
class Character
  attr_reader :name, :hp, :attack

  def initialize(name)
    @name = name
    @hp = 100
    @attack = 10
  end
end

class Warrior < Character
  def initialize(name)
    super
    @hp = 150      # 전사는 HP가 높음
    @attack = 20
  end

  def berserk!
    @attack *= 2
    puts "#{@name}의 광전사 모드! 공격력 2배!"
  end
end

class Mage < Character
  def initialize(name)
    super
    @mp = 100
  end

  def fireball(target)
    if @mp >= 20
      @mp -= 20
      damage = 50
      puts "#{@name}의 파이어볼! #{damage} 마법 데미지!"
    else
      puts "마나가 부족합니다!"
    end
  end
end
```

-----

## Chapter 10: Bundler와 Gem — Ruby의 보물 창고

**핵심 내용:**

- Gem이란? (Ruby의 패키지 시스템)
- Bundler 설치와 `Gemfile` 작성
- `bundle install`과 `bundle exec`
- 유용한 Gem 탐색 (rubygems.org)
- Ruby 4.0: Bundler 4 기본 번들!

```ruby
# Gemfile
source "https://rubygems.org"

ruby "~> 4.0"

gem "httpx"       # HTTP 클라이언트
gem "nokogiri"    # HTML 파싱
gem "tty-prompt"  # 대화형 CLI
```

```bash
# 터미널에서
bundle install
bundle exec ruby my_script.rb
```

**💡 미니 실습: "대화형 CLI 메뉴"**

```ruby
require "tty-prompt"

prompt = TTY::Prompt.new

choice = prompt.select("무엇을 할까요?") do |menu|
  menu.choice "던전 탐험", :explore
  menu.choice "상점 방문", :shop
  menu.choice "상태 확인", :status
  menu.choice "게임 종료", :quit
end

case choice
when :explore then puts "던전으로 이동합니다..."
when :shop then puts "상점에 입장합니다..."
when :status then puts "현재 상태를 표시합니다..."
when :quit then puts "안녕히 가세요!"
end
```

-----

## Chapter 11: HTTP 요청 — 웹과 대화하기

**핵심 내용:**

- HTTP 기초 (GET, POST, 상태 코드)
- `httpx` gem으로 API 호출
- JSON 파싱 (`JSON.parse`)
- 에러 처리 (`begin...rescue...end`)
- Ruby 4.0: 안정적인 예외 처리 패턴

```ruby
require "httpx"
require "json"

# 무료 API로 랜덤 유저 정보 가져오기
response = HTTPX.get("https://randomuser.me/api/")

if response.status == 200
  data = JSON.parse(response.body)
  user = data["results"].first

  puts "🎲 랜덤 유저 생성!"
  puts "   이름: #{user["name"]["first"]} #{user["name"]["last"]}"
  puts "   국가: #{user["location"]["country"]}"
  puts "   이메일: #{user["email"]}"
else
  puts "❌ 요청 실패: #{response.status}"
end
```

**💡 미니 실습: "날씨 정보 가져오기"**

```ruby
require "httpx"
require "json"

def get_weather(city)
  # Open-Meteo API (무료, API 키 불필요)
  # 서울 좌표: 위도 37.5665, 경도 126.9780
  coords = {
    "서울" => [37.5665, 126.9780],
    "부산" => [35.1796, 129.0756],
    "제주" => [33.4996, 126.5312]
  }

  lat, lon = coords[city] || coords["서울"]
  url = "https://api.open-meteo.com/v1/forecast?latitude=#{lat}&longitude=#{lon}&current_weather=true"

  response = HTTPX.get(url)
  data = JSON.parse(response.body)
  weather = data["current_weather"]

  {
    city: city,
    temperature: weather["temperature"],
    windspeed: weather["windspeed"],
    time: weather["time"]
  }
rescue => e
  { error: e.message }
end

result = get_weather("서울")
if result[:error]
  puts "❌ #{result[:error]}"
else
  puts "🌡️ #{result[:city]} 현재 날씨"
  puts "   기온: #{result[:temperature]}°C"
  puts "   풍속: #{result[:windspeed]} km/h"
end
```

-----

## Chapter 12: HTML 파싱 — 웹 스크래핑의 세계

**핵심 내용:**

- HTML 구조 이해 (태그, 속성, 중첩)
- `nokogiri` gem으로 HTML 파싱
- CSS 선택자로 원하는 데이터 추출
- 웹 스크래핑 윤리와 `robots.txt`

```ruby
require "httpx"
require "nokogiri"

# Ruby 공식 뉴스 페이지 스크래핑
response = HTTPX.get("https://www.ruby-lang.org/en/news/")
doc = Nokogiri::HTML(response.body)

puts "📰 Ruby 최신 뉴스"
puts "=" * 50

doc.css(".post-title").first(5).each do |title|
  link = title.at_css("a")
  puts "• #{link.text.strip}"
  puts "  #{link['href']}"
  puts
end
```

**💡 미니 실습: "실시간 환율 조회"**

```ruby
require "httpx"
require "json"

def get_exchange_rate
  # 무료 환율 API
  response = HTTPX.get("https://open.er-api.com/v6/latest/USD")
  data = JSON.parse(response.body)

  rates = data["rates"]

  puts "💱 환율 정보 (USD 기준)"
  puts "   KRW: #{rates['KRW'].round(2)}원"
  puts "   JPY: #{rates['JPY'].round(2)}엔"
  puts "   EUR: #{rates['EUR'].round(4)}유로"
  puts "   업데이트: #{data['time_last_update_utc']}"
end

get_exchange_rate
```

-----

## Chapter 13: Pattern Matching — 데이터를 우아하게 다루기

**핵심 내용:**

- `case...in` 문법 (Ruby 3.0+ / 4.0 완전 지원)
- 배열 패턴 매칭
- 해시 패턴 매칭
- 가드 조건 (`if`)
- 변수 바인딩

```ruby
# API 응답 파싱에 Pattern Matching 활용
def parse_weather_response(data)
  case data
  in { current_weather: { temperature: temp, windspeed: wind } }
    puts "🌡️ 기온: #{temp}°C, 풍속: #{wind}km/h"

  in { error: { message: msg } }
    puts "❌ 에러: #{msg}"

  in { results: [] }
    puts "⚠️ 결과 없음"

  else
    puts "❓ 알 수 없는 형식"
  end
end

# 배열 패턴 매칭
def describe_list(list)
  case list
  in []
    "빈 목록입니다"
  in [single]
    "단일 항목: #{single}"
  in [first, second]
    "두 항목: #{first}와 #{second}"
  in [first, *rest]
    "첫 항목: #{first}, 나머지 #{rest.size}개"
  end
end

puts describe_list([])
puts describe_list(["사과"])
puts describe_list(["사과", "바나나"])
puts describe_list(["사과", "바나나", "체리", "포도"])
```

**💡 미니 실습: "JSON 데이터 정제기"**

```ruby
# API 응답을 깔끔한 구조로 변환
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

-----

## 🚀 메인 프로젝트: 나만의 비서 — 실시간 정보 수집기

### 프로젝트 개요

여러 웹 소스에서 실시간 정보를 수집하여 **터미널 대시보드**로 보여주는 CLI 앱을 만듭니다.

### 구현 기능

1. **날씨 정보**: 현재 위치 기온/습도/풍속
1. **환율 정보**: USD/KRW, JPY/KRW 실시간 환율
1. **뉴스 헤드라인**: Ruby/개발 관련 최신 소식
1. **깔끔한 출력**: 색상과 박스로 정리된 터미널 UI

### 프로젝트 구조

```
info_collector/
├── Gemfile
├── main.rb
├── lib/
│   ├── collector.rb
│   ├── sources/
│   │   ├── weather.rb
│   │   ├── exchange.rb
│   │   └── news.rb
│   └── formatters/
│       └── terminal.rb
└── config.yml
```

### 핵심 코드

```ruby
# Gemfile
source "https://rubygems.org"
ruby "~> 4.0"

gem "httpx"
gem "nokogiri"
gem "tty-prompt"
gem "tty-box"
gem "tty-spinner"
gem "pastel"

# lib/collector.rb
require "httpx"
require "json"

module InfoCollector
  class Base
    def fetch
      raise NotImplementedError
    end

    protected

    def http_get(url)
      response = HTTPX.get(url)
      return nil unless response.status == 200
      JSON.parse(response.body)
    rescue => e
      { error: e.message }
    end
  end
end

# lib/sources/weather.rb
module InfoCollector
  class Weather < Base
    API_URL = "https://api.open-meteo.com/v1/forecast"

    def initialize(lat: 37.5665, lon: 126.9780)
      @lat = lat
      @lon = lon
    end

    def fetch
      url = "#{API_URL}?latitude=#{@lat}&longitude=#{@lon}&current_weather=true"
      data = http_get(url)

      case data
      in { current_weather: { temperature:, windspeed:, weathercode: } }
        {
          temperature: temperature,
          windspeed: windspeed,
          condition: weather_condition(weathercode)
        }
      in { error: message }
        { error: message }
      else
        { error: "데이터 파싱 실패" }
      end
    end

    private

    def weather_condition(code)
      case code
      when 0 then "☀️ 맑음"
      when 1..3 then "⛅ 구름 조금"
      when 45, 48 then "🌫️ 안개"
      when 51..55 then "🌧️ 이슬비"
      when 61..65 then "🌧️ 비"
      when 71..75 then "🌨️ 눈"
      when 95..99 then "⛈️ 뇌우"
      else "❓ 알 수 없음"
      end
    end
  end
end

# lib/sources/exchange.rb
module InfoCollector
  class Exchange < Base
    API_URL = "https://open.er-api.com/v6/latest/USD"

    def fetch
      data = http_get(API_URL)

      case data
      in { rates: { "KRW" => krw, "JPY" => jpy, "EUR" => eur } }
        {
          usd_krw: krw.round(2),
          jpy_krw: (krw / jpy).round(4),
          eur_krw: (krw / eur).round(2)
        }
      else
        { error: "환율 정보 조회 실패" }
      end
    end
  end
end

# lib/formatters/terminal.rb
require "tty-box"
require "pastel"

module InfoCollector
  class TerminalFormatter
    def initialize
      @pastel = Pastel.new
    end

    def render(data)
      clear_screen

      puts @pastel.bold.cyan("╔══════════════════════════════════════════╗")
      puts @pastel.bold.cyan("║     🤖 나만의 비서 - 실시간 정보 수집기      ║")
      puts @pastel.bold.cyan("╚══════════════════════════════════════════╝")
      puts

      render_weather(data[:weather])
      render_exchange(data[:exchange])
      render_news(data[:news]) if data[:news]

      puts
      puts @pastel.dim("마지막 업데이트: #{Time.now.strftime('%Y-%m-%d %H:%M:%S')}")
    end

    private

    def clear_screen
      system("clear") || system("cls")
    end

    def render_weather(weather)
      puts @pastel.bold.yellow("🌤️ 날씨 정보")

      if weather[:error]
        puts "   #{@pastel.red(weather[:error])}"
      else
        puts "   #{weather[:condition]}"
        puts "   기온: #{@pastel.green("#{weather[:temperature]}°C")}"
        puts "   풍속: #{weather[:windspeed]} km/h"
      end
      puts
    end

    def render_exchange(exchange)
      puts @pastel.bold.yellow("💱 환율 정보")

      if exchange[:error]
        puts "   #{@pastel.red(exchange[:error])}"
      else
        puts "   1 USD = #{@pastel.green("#{exchange[:usd_krw]}원")}"
        puts "   100 JPY = #{@pastel.green("#{(exchange[:jpy_krw] * 100).round(2)}원")}"
        puts "   1 EUR = #{@pastel.green("#{exchange[:eur_krw]}원")}"
      end
      puts
    end

    def render_news(news)
      puts @pastel.bold.yellow("📰 최신 소식")

      if news[:error]
        puts "   #{@pastel.red(news[:error])}"
      else
        news[:headlines].first(5).each.with_index(1) do |headline, i|
          puts "   #{i}. #{headline}"
        end
      end
    end
  end
end

# main.rb
require_relative "lib/collector"
require_relative "lib/sources/weather"
require_relative "lib/sources/exchange"
require_relative "lib/formatters/terminal"
require "tty-prompt"
require "tty-spinner"

module InfoCollector
  class App
    def initialize
      @weather = Weather.new(lat: 37.5665, lon: 126.9780)  # 서울
      @exchange = Exchange.new
      @formatter = TerminalFormatter.new
    end

    def run
      loop do
        data = fetch_all_data
        @formatter.render(data)

        prompt = TTY::Prompt.new
        choice = prompt.select("무엇을 할까요?") do |menu|
          menu.choice "새로고침", :refresh
          menu.choice "도시 변경", :city
          menu.choice "종료", :quit
        end

        case choice
        when :refresh
          next
        when :city
          change_city
        when :quit
          puts "안녕히 가세요! 👋"
          break
        end
      end
    end

    private

    def fetch_all_data
      spinner = TTY::Spinner.new("[:spinner] 정보 수집 중...", format: :dots)
      spinner.auto_spin

      data = {
        weather: @weather.fetch,
        exchange: @exchange.fetch
      }

      spinner.success("완료!")
      sleep 0.5
      data
    end

    def change_city
      prompt = TTY::Prompt.new
      cities = {
        "서울" => [37.5665, 126.9780],
        "부산" => [35.1796, 129.0756],
        "제주" => [33.4996, 126.5312],
        "대전" => [36.3504, 127.3845],
        "광주" => [35.1595, 126.8526]
      }

      city = prompt.select("도시를 선택하세요:", cities.keys)
      lat, lon = cities[city]
      @weather = Weather.new(lat: lat, lon: lon)
      puts "📍 #{city}로 변경되었습니다!"
      sleep 1
    end
  end
end

# 실행
InfoCollector::App.new.run
```

### 기대 효과

- **실용적인 도구**를 직접 만들어 보며 OOP의 장점 체감
- API와 웹 스크래핑으로 **웹의 작동 원리** 이해
- Rails 학습 전, HTTP 요청/응답의 기초 다지기

-----

# [Part 3] 🖥️ 데스크탑 앱: GUI와 시스템 제어

**목표:**

- 파일 시스템 조작과 예외 처리를 마스터한다.
- GUI 라이브러리로 **눈에 보이는 앱**을 만든다.
- 완성된 앱을 실제로 사용할 수 있도록 패키징한다.

-----

## Chapter 14: 파일 시스템 다루기 (File I/O)

**핵심 내용:**

- `File` 클래스로 파일 읽기/쓰기
- `Dir` 클래스로 디렉토리 탐색
- `FileUtils`로 파일 복사/이동/삭제
- 경로 다루기 (`File.join`, `File.expand_path`)
- 블록을 활용한 안전한 파일 처리

```ruby
require "fileutils"

# 현재 디렉토리의 모든 파일 조회
Dir.glob("*").each do |file|
  if File.file?(file)
    ext = File.extname(file)
    size = File.size(file)
    puts "📄 #{file} (#{ext}, #{size} bytes)"
  elsif File.directory?(file)
    puts "📁 #{file}/"
  end
end

# 파일 정보 상세 조회
def file_info(path)
  return nil unless File.exist?(path)

  stat = File.stat(path)
  {
    name: File.basename(path),
    ext: File.extname(path).downcase,
    size: stat.size,
    created: stat.birthtime,
    modified: stat.mtime,
    type: stat.directory? ? :directory : :file
  }
end

p file_info("test.rb")
```

**💡 미니 실습: "파일 확장자별 분류기"**

```ruby
require "fileutils"

def categorize_extension(ext)
  case ext.downcase
  when ".jpg", ".jpeg", ".png", ".gif", ".webp"
    "이미지"
  when ".mp4", ".mov", ".avi", ".mkv"
    "영상"
  when ".mp3", ".wav", ".flac"
    "음악"
  when ".pdf", ".doc", ".docx", ".txt", ".md"
    "문서"
  when ".zip", ".rar", ".7z", ".tar"
    "압축"
  when ".rb", ".py", ".js", ".html", ".css"
    "코드"
  else
    "기타"
  end
end

# 현재 폴더 파일 분석
categories = Hash.new { |h, k| h[k] = [] }

Dir.glob("*").each do |file|
  next unless File.file?(file)

  ext = File.extname(file)
  category = categorize_extension(ext)
  categories[category] << file
end

categories.each do |category, files|
  puts "\n📁 #{category} (#{files.size}개)"
  files.each { puts "   - #{_1}" }
end
```

-----

## Chapter 15: 예외 처리 — 실패에 대비하기

**핵심 내용:**

- `begin...rescue...ensure...end`
- 예외 클래스 계층 구조
- 커스텀 예외 클래스 만들기
- `raise`로 예외 발생시키기
- 로깅과 에러 리포트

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
    puts e.backtrace.first(3).join("\n")
    false
  end
end

organizer = FileOrganizer.new
organizer.safe_operation do
  organizer.move_file("test.txt", "backup/test.txt")
end
```

**💡 미니 실습: "안전한 파일 복사기"**

```ruby
def safe_copy(source, dest)
  # 소스 파일 확인
  unless File.exist?(source)
    return { success: false, error: "소스 파일이 없습니다" }
  end

  # 목적지 폴더 생성
  dest_dir = File.dirname(dest)
  FileUtils.mkdir_p(dest_dir) unless Dir.exist?(dest_dir)

  # 덮어쓰기 확인
  if File.exist?(dest)
    print "⚠️ 파일이 이미 존재합니다. 덮어쓸까요? (y/n): "
    return { success: false, error: "취소됨" } unless gets.chomp.downcase == "y"
  end

  # 복사 실행
  FileUtils.cp(source, dest)
  { success: true, message: "복사 완료!" }

rescue Errno::EACCES
  { success: false, error: "권한이 없습니다" }
rescue => e
  { success: false, error: e.message }
end

result = safe_copy("original.txt", "backup/original.txt")
puts result[:success] ? "✅ #{result[:message]}" : "❌ #{result[:error]}"
```

-----

## Chapter 16: GUI 프로그래밍 — 눈에 보이는 앱

**핵심 내용:**

- GUI 라이브러리 선택 (Glimmer DSL for LibUI)
- 윈도우, 버튼, 레이블 기본 요소
- 이벤트 처리 (클릭, 입력)
- 레이아웃 구성 (수직/수평 박스)

```ruby
# Gemfile에 추가
# gem "glimmer-dsl-libui"

require "glimmer-dsl-libui"

include Glimmer

window("첫 번째 GUI 앱", 300, 200) {
  margined true

  vertical_box {
    label("안녕하세요, Ruby GUI! 🎉") {
      stretchy false
    }

    button("클릭하세요!") {
      on_clicked do
        msg_box("알림", "버튼이 클릭되었습니다!")
      end
    }

    entry { |e|
      text "이름을 입력하세요"

      on_changed do
        puts "입력: #{e.text}"
      end
    }
  }
}.show
```

**💡 미니 실습: "간단한 계산기 GUI"**

```ruby
require "glimmer-dsl-libui"

include Glimmer

@result = ""

window("Ruby 계산기", 250, 300) {
  margined true

  vertical_box {
    entry { |e|
      @display = e
      text @result
      read_only true
    }

    grid {
      %w[7 8 9 /
         4 5 6 *
         1 2 3 -
         C 0 = +].each_slice(4).with_index do |row, row_idx|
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

-----

## Chapter 17: 완성된 앱 만들기 — 통합과 마무리

**핵심 내용:**

- 설정 파일 (YAML/JSON) 관리
- 로깅 시스템 구축
- 에러 복구와 사용자 피드백
- 앱 배포 준비 (실행 파일 만들기)

```ruby
require "yaml"
require "logger"

class AppConfig
  CONFIG_PATH = File.expand_path("~/.desktop_cleaner.yml")

  DEFAULTS = {
    "target_folder" => "~/Desktop",
    "categories" => {
      "이미지" => %w[.jpg .jpeg .png .gif .webp],
      "문서" => %w[.pdf .doc .docx .txt .md],
      "영상" => %w[.mp4 .mov .avi .mkv],
      "음악" => %w[.mp3 .wav .flac],
      "압축" => %w[.zip .rar .7z]
    },
    "auto_create_folders" => true,
    "move_to_trash" => false
  }

  def self.load
    if File.exist?(CONFIG_PATH)
      YAML.load_file(CONFIG_PATH)
    else
      save(DEFAULTS)
      DEFAULTS
    end
  end

  def self.save(config)
    File.write(CONFIG_PATH, config.to_yaml)
  end
end

class AppLogger
  def initialize
    @logger = Logger.new(
      File.expand_path("~/.desktop_cleaner.log"),
      "daily"  # 매일 새 로그 파일
    )
    @logger.level = Logger::INFO
  end

  def info(message)
    @logger.info(message)
    puts "ℹ️ #{message}"
  end

  def error(message)
    @logger.error(message)
    puts "❌ #{message}"
  end

  def success(message)
    @logger.info("[SUCCESS] #{message}")
    puts "✅ #{message}"
  end
end
```

-----

## 🚀 최종 프로젝트: 스마트 데스크탑 클리너 (GUI)

### 프로젝트 개요

바탕화면의 파일들을 **확장자별로 자동 분류**하여 정리해주는 GUI 앱을 만듭니다.

### 구현 기능

1. **폴더 선택**: 정리할 폴더 지정 (기본: 바탕화면)
1. **미리보기**: 정리될 파일 목록 미리 확인
1. **자동 분류**: 확장자별 폴더 생성 및 파일 이동
1. **결과 리포트**: 정리된 파일 수, 생성된 폴더 등 요약
1. **설정 저장**: 사용자 설정 기억

### 프로젝트 구조

```
desktop_cleaner/
├── Gemfile
├── main.rb
├── lib/
│   ├── cleaner.rb
│   ├── file_scanner.rb
│   ├── file_mover.rb
│   ├── config.rb
│   └── logger.rb
├── ui/
│   ├── main_window.rb
│   ├── preview_dialog.rb
│   └── result_dialog.rb
└── config.yml
```

### 핵심 코드

```ruby
# Gemfile
source "https://rubygems.org"
ruby "~> 4.0"

gem "glimmer-dsl-libui"
gem "fileutils"

# lib/file_scanner.rb
class FileScanner
  CATEGORIES = {
    images: %w[.jpg .jpeg .png .gif .webp .svg .bmp .ico],
    documents: %w[.pdf .doc .docx .xls .xlsx .ppt .pptx .txt .md .rtf],
    videos: %w[.mp4 .mov .avi .mkv .wmv .flv .webm],
    audio: %w[.mp3 .wav .flac .aac .ogg .wma],
    archives: %w[.zip .rar .7z .tar .gz .bz2],
    code: %w[.rb .py .js .ts .html .css .json .yml .yaml .xml]
  }

  CATEGORY_NAMES = {
    images: "📷 이미지",
    documents: "📄 문서",
    videos: "🎬 영상",
    audio: "🎵 음악",
    archives: "📦 압축파일",
    code: "💻 코드",
    others: "📁 기타"
  }

  def initialize(path)
    @path = File.expand_path(path)
  end

  def scan
    files = Dir.glob(File.join(@path, "*"))
                .select { File.file?(_1) }

    categorized = Hash.new { |h, k| h[k] = [] }

    files.each do |file|
      ext = File.extname(file).downcase
      category = find_category(ext)

      categorized[category] << {
        path: file,
        name: File.basename(file),
        ext: ext,
        size: File.size(file),
        category: category
      }
    end

    categorized
  end

  private

  def find_category(ext)
    CATEGORIES.each do |category, extensions|
      return category if extensions.include?(ext)
    end
    :others
  end
end

# lib/file_mover.rb
require "fileutils"

class FileMover
  def initialize(base_path, logger: nil)
    @base_path = File.expand_path(base_path)
    @logger = logger
    @results = { moved: 0, failed: 0, folders_created: [] }
  end

  def organize(categorized_files)
    categorized_files.each do |category, files|
      next if files.empty?

      folder_name = FileScanner::CATEGORY_NAMES[category].gsub(/[^\w가-힣]/, "").strip
      folder_name = category.to_s.capitalize if folder_name.empty?

      dest_folder = File.join(@base_path, folder_name)

      # 폴더 생성
      unless Dir.exist?(dest_folder)
        FileUtils.mkdir_p(dest_folder)
        @results[:folders_created] << folder_name
        log("폴더 생성: #{folder_name}")
      end

      # 파일 이동
      files.each do |file|
        move_file(file[:path], dest_folder)
      end
    end

    @results
  end

  private

  def move_file(source, dest_folder)
    filename = File.basename(source)
    dest = File.join(dest_folder, filename)

    # 중복 파일 처리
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
    @results[:moved] += 1
    log("이동: #{filename} -> #{File.basename(dest_folder)}/")

  rescue => e
    @results[:failed] += 1
    log("실패: #{filename} - #{e.message}", :error)
  end

  def log(message, level = :info)
    return unless @logger
    @logger.send(level, message)
  end
end

# ui/main_window.rb
require "glimmer-dsl-libui"

class MainWindow
  include Glimmer

  def initialize(cleaner)
    @cleaner = cleaner
    @target_path = File.expand_path("~/Desktop")
    @scan_result = nil
  end

  def launch
    window("🧹 스마트 데스크탑 클리너", 500, 400) {
      margined true

      vertical_box {
        # 헤더
        horizontal_box {
          stretchy false

          label("정리할 폴더:") {
            stretchy false
          }

          entry { |e|
            @path_entry = e
            text @target_path

            on_changed do
              @target_path = e.text
            end
          }

          button("📁 선택") {
            stretchy false

            on_clicked do
              # 폴더 선택 다이얼로그
              folder = open_folder
              if folder
                @target_path = folder
                @path_entry.text = folder
              end
            end
          }
        }

        horizontal_separator { stretchy false }

        # 스캔 버튼
        button("🔍 파일 스캔") {
          stretchy false

          on_clicked do
            scan_files
          end
        }

        # 결과 영역
        group("스캔 결과") {
          @result_area = multiline_entry {
            read_only true
            text "폴더를 선택하고 '파일 스캔' 버튼을 클릭하세요."
          }
        }

        horizontal_separator { stretchy false }

        # 액션 버튼들
        horizontal_box {
          stretchy false

          button("✨ 정리 시작") {
            on_clicked do
              if @scan_result && !@scan_result.empty?
                organize_files
              else
                msg_box_error("오류", "먼저 파일을 스캔해주세요.")
              end
            end
          }

          button("⚙️ 설정") {
            on_clicked do
              show_settings
            end
          }

          button("❌ 종료") {
            on_clicked do
              exit 0
            end
          }
        }
      }
    }.show
  end

  private

  def scan_files
    unless Dir.exist?(@target_path)
      msg_box_error("오류", "폴더가 존재하지 않습니다: #{@target_path}")
      return
    end

    scanner = FileScanner.new(@target_path)
    @scan_result = scanner.scan

    # 결과 표시
    output = []
    total = 0

    @scan_result.each do |category, files|
      next if files.empty?

      category_name = FileScanner::CATEGORY_NAMES[category]
      output << "#{category_name}: #{files.size}개"
      files.first(3).each { output << "  - #{_1[:name]}" }
      output << "  ... 외 #{files.size - 3}개" if files.size > 3
      output << ""
      total += files.size
    end

    if total == 0
      @result_area.text = "정리할 파일이 없습니다! 🎉"
    else
      output.unshift("총 #{total}개 파일 발견\n")
      @result_area.text = output.join("\n")
    end
  end

  def organize_files
    # 확인 다이얼로그
    total = @scan_result.values.flatten.size

    response = msg_box(
      "확인",
      "#{total}개 파일을 정리하시겠습니까?\n이 작업은 되돌릴 수 없습니다."
    )

    return unless response

    # 정리 실행
    mover = FileMover.new(@target_path)
    results = mover.organize(@scan_result)

    # 결과 표시
    report = [
      "✅ 정리 완료!",
      "",
      "📊 결과 요약:",
      "  - 이동된 파일: #{results[:moved]}개",
      "  - 실패: #{results[:failed]}개",
      "  - 생성된 폴더: #{results[:folders_created].join(', ')}"
    ]

    @result_area.text = report.join("\n")
    @scan_result = nil

    msg_box("완료", "파일 정리가 완료되었습니다! 🎉")
  end

  def show_settings
    # 설정 다이얼로그 (간단 버전)
    msg_box("설정", "설정 기능은 추후 업데이트 예정입니다.")
  end
end

# main.rb
require_relative "lib/file_scanner"
require_relative "lib/file_mover"
require_relative "ui/main_window"

puts "🧹 스마트 데스크탑 클리너 시작..."
puts "Ruby #{RUBY_VERSION}"

app = MainWindow.new(nil)
app.launch
```

### 실행 방법

```bash
cd desktop_cleaner
bundle install
bundle exec ruby main.rb
```

### 기대 효과

- **실용적인 데스크탑 앱**을 직접 만들어 성취감 극대화
- 파일 시스템, 예외 처리, GUI를 모두 통합한 종합 프로젝트
- "Ruby로 이런 것도 만들 수 있구나!" 하는 자신감 획득

-----

# 📚 부록

## A. 학습 로드맵 요약

```
Week 1-3: Part 1 (기초 문법)
├─ Ch 1-3: Ruby 설치, 변수, 조건문
├─ Ch 4-6: 반복문, 배열/해시, 메서드
└─ 🎮 프로젝트: 텍스트 로그라이크 게임

Week 4-6: Part 2 (OOP & 라이브러리)
├─ Ch 7-9: VS Code, 클래스, 상속/모듈
├─ Ch 10-13: Bundler, HTTP, 파싱, Pattern Matching
└─ 🌐 프로젝트: 실시간 정보 수집기

Week 7-8: Part 3 (GUI & 시스템)
├─ Ch 14-16: File I/O, 예외 처리, GUI
├─ Ch 17: 앱 통합 및 마무리
└─ 🖥️ 프로젝트: 스마트 데스크탑 클리너
```

## B. Ruby 4.0 핵심 기능 정리

|기능                             |설명                 |사용 챕터   |
|-------------------------------|-------------------|--------|
|`Set` 기본 내장                    |`require 'set'` 불필요|Ch 2    |
|줄 시작 논리 연산자                    |`&&`, `\|\|` 줄바꿈 후 사용|Ch 3    |
|`instance_variables_to_inspect`|inspect 출력 커스터마이징  |Ch 8    |
|Bundler 4 기본 번들                |별도 설치 불필요          |Ch 10   |
|Pattern Matching 완전 지원         |`case...in` 구문     |Ch 3, 13|
|Numbered Parameters            |`_1`, `_2` 등       |Ch 4, 5 |

## C. 추천 다음 단계

이 과정을 완료한 후:

1. **Ruby 심화**: 메타프로그래밍, 블록/Proc/Lambda 심화
1. **Rails 입문**: MVC 패턴, ActiveRecord, RESTful API
1. **실전 프로젝트**: 개인 블로그, API 서버, 자동화 도구

-----

> 💬 **강사의 한마디**
>
> "프로그래밍은 문법을 외우는 게 아니라, 만들고 싶은 것을 만들어가는 과정입니다.
> 이 커리큘럼의 모든 예제는 '왜 이걸 배워야 하지?'라는 질문에 답할 수 있도록 설계했습니다.
>
> 게임을 만들면서 조건문이 왜 필요한지 느끼고,
> 정보 수집기를 만들면서 클래스가 왜 편한지 깨닫고,
> 데스크탑 앱을 완성하면서 '나도 개발자구나!'라는 자신감을 얻으세요.
>
> Ruby의 매력은 '인간 친화적인 문법'입니다.
> 코드를 읽으면 마치 영어 문장처럼 읽히죠.
> 이 과정을 마치면 Rails라는 더 넓은 세계가 기다리고 있습니다. 화이팅! 💎"

-----

*Ruby 4.0 기준 | 2026년 1월 업데이트*
