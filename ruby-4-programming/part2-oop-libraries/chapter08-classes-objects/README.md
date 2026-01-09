# Chapter 8: 클래스와 객체 — 코드에 생명을 불어넣다

## 학습 목표

- 클래스 정의 (`class...end`)를 익힌다
- `initialize` 생성자와 인스턴스 변수 (`@`)를 이해한다
- `attr_reader`, `attr_writer`, `attr_accessor`를 사용한다
- 인스턴스 메서드와 `self`를 배운다
- Ruby 4.0의 `instance_variables_to_inspect`를 활용한다

## 왜 클래스가 필요할까?

### 해시로 관리하는 방식 (Part 1)

```ruby
player = { name: "용사", hp: 100, attack: 15 }
monster = { name: "고블린", hp: 50, attack: 10 }

# 문제점:
# 1. 실수로 잘못된 키 사용 가능 (player[:hP])
# 2. 관련 메서드가 흩어져 있음
# 3. 데이터 검증이 어려움
```

### 클래스로 관리하는 방식

```ruby
class Player
  # 데이터와 동작이 함께!
end

hero = Player.new("용사")
hero.attack(monster)  # 직관적인 인터페이스
```

## 클래스 기본 구조

```ruby
class Monster
  def initialize(name, hp, attack)
    @name = name      # @ = 인스턴스 변수
    @hp = hp
    @attack = attack
  end

  def info
    "#{@name} - HP: #{@hp}, ATK: #{@attack}"
  end
end

# 객체 생성
goblin = Monster.new("고블린", 50, 10)
puts goblin.info  # => 고블린 - HP: 50, ATK: 10
```

## 인스턴스 변수 (@)

`@`로 시작하는 변수는 **인스턴스 변수**입니다.
객체가 살아있는 동안 유지됩니다.

```ruby
class Player
  def initialize(name)
    @name = name
    @hp = 100
    @level = 1
  end

  def show_stats
    puts "이름: #{@name}"
    puts "HP: #{@hp}"
    puts "레벨: #{@level}"
  end
end
```

## 접근자 메서드 (Getter/Setter)

### 수동으로 작성

```ruby
class Player
  def initialize(name)
    @name = name
    @hp = 100
  end

  # Getter
  def name
    @name
  end

  def hp
    @hp
  end

  # Setter
  def hp=(value)
    @hp = value
  end
end

player = Player.new("용사")
puts player.name     # Getter 호출
player.hp = 80       # Setter 호출
```

### attr_* 로 자동 생성

```ruby
class Player
  attr_reader :name        # 읽기 전용
  attr_writer :hp          # 쓰기 전용 (드묾)
  attr_accessor :level     # 읽기 + 쓰기

  def initialize(name)
    @name = name
    @hp = 100
    @level = 1
  end
end

player = Player.new("용사")
puts player.name      # OK
# player.name = "X"   # Error! (reader만 있음)
player.level = 5      # OK (accessor)
puts player.level     # OK
```

### attr_* 정리

| 메서드 | 기능 | 예시 |
|--------|------|------|
| `attr_reader` | 읽기 전용 | `player.name` |
| `attr_writer` | 쓰기 전용 | `player.hp = 50` |
| `attr_accessor` | 읽기+쓰기 | 둘 다 가능 |

## 인스턴스 메서드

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

  def heal(amount)
    @hp = [@hp + amount, @max_hp].min
    puts "#{@name}의 HP가 #{amount} 회복! (HP: #{@hp}/#{@max_hp})"
  end
end

goblin = Monster.new("고블린", 50, 10)
goblin.take_damage(15)
puts "살아있나? #{goblin.alive?}"
goblin.heal(10)
```

## self 키워드

`self`는 현재 객체 자신을 가리킵니다.

```ruby
class Player
  attr_accessor :name, :hp

  def initialize(name)
    @name = name
    @hp = 100
  end

  def introduce
    # self.name과 @name은 같음
    puts "저는 #{self.name}입니다. HP: #{self.hp}"
  end

  def compare(other)
    if self.hp > other.hp
      puts "#{self.name}이(가) 더 건강합니다!"
    else
      puts "#{other.name}이(가) 더 건강합니다!"
    end
  end
end
```

## Ruby 4.0: instance_variables_to_inspect

디버깅 시 `p` 또는 `inspect` 출력을 커스터마이징할 수 있습니다:

```ruby
class Monster
  attr_reader :name, :hp, :attack

  def initialize(name, hp, attack)
    @name = name
    @hp = hp
    @max_hp = hp
    @attack = attack
    @internal_id = rand(1000)  # 내부용
  end

  # Ruby 4.0: inspect 출력 커스터마이징
  def instance_variables_to_inspect
    [:@name, :@hp]  # @max_hp, @attack, @internal_id는 숨김
  end
end

goblin = Monster.new("고블린", 50, 10)
p goblin  # => #<Monster @name="고블린" @hp=50>
```

## to_s 메서드 오버라이드

`puts`로 객체를 출력할 때의 형식을 정의합니다:

```ruby
class Character
  attr_accessor :name, :hp, :attack

  def initialize(name:, hp: 100, attack: 10)
    @name = name
    @hp = hp
    @attack = attack
  end

  def to_s
    "#{@name} (HP: #{@hp}, ATK: #{@attack})"
  end
end

hero = Character.new(name: "용사", hp: 120, attack: 15)
puts hero  # => 용사 (HP: 120, ATK: 15)
```

## 미니 실습: "캐릭터 클래스 리팩토링"

```ruby
class Character
  attr_accessor :name, :hp, :attack

  def initialize(name:, hp: 100, attack: 10)
    @name = name
    @hp = hp
    @max_hp = hp
    @attack = attack
  end

  def attack!(target)
    damage = @attack + rand(-3..3)
    target.hp -= damage
    puts "#{@name}의 공격! #{target.name}에게 #{damage} 데미지!"
  end

  def alive?
    @hp > 0
  end

  def to_s
    "#{@name} (HP: #{@hp}, ATK: #{@attack})"
  end
end

# 사용
hero = Character.new(name: "용사", hp: 120, attack: 15)
slime = Character.new(name: "슬라임", hp: 30, attack: 5)

puts hero
puts slime

hero.attack!(slime)
puts slime
```

## 연습 문제

### 문제 1: Item 클래스

아이템 클래스를 만드세요:
- 속성: name, type, effect
- 메서드: `info` (아이템 정보 문자열 반환)

### 문제 2: Player 클래스 확장

다음 기능을 가진 Player 클래스:
- `level_up!` - 레벨업, HP/ATK 증가
- `use_potion(potion)` - 포션 사용, HP 회복
- `can_level_up?` - 경험치 체크

### 문제 3: 전투 시스템

Character 클래스에 전투 메서드 추가:
- `take_damage(amount)` - 데미지 적용
- `battle(enemy)` - 상대와 전투 (HP가 0이 될 때까지)

## 정리

| 개념 | 설명 | 예시 |
|------|------|------|
| class | 클래스 정의 | `class Monster ... end` |
| initialize | 생성자 | `def initialize(name)` |
| @변수 | 인스턴스 변수 | `@name = name` |
| attr_reader | 읽기 전용 속성 | `attr_reader :name` |
| attr_accessor | 읽기/쓰기 속성 | `attr_accessor :hp` |
| self | 현재 객체 | `self.name` |
| to_s | 문자열 변환 | `puts object` |

## 다음 챕터

[Chapter 9: 상속과 모듈 — 코드 재사용의 기술](../chapter09-inheritance-modules/)
