# Chapter 9: 상속과 모듈 — 코드 재사용의 기술

## 학습 목표

- 클래스 상속 (`<`)을 이해한다
- `super` 키워드로 부모 메서드를 호출한다
- 모듈(Module)과 믹스인(Mixin)을 배운다
- `include` vs `extend`의 차이를 안다
- 네임스페이스로서의 모듈을 활용한다

## 클래스 상속

상속은 기존 클래스의 기능을 **물려받아** 확장하는 것입니다.

```ruby
# 부모 클래스
class Character
  attr_reader :name, :hp, :attack

  def initialize(name)
    @name = name
    @hp = 100
    @attack = 10
  end

  def info
    "#{@name} - HP: #{@hp}, ATK: #{@attack}"
  end
end

# 자식 클래스 (상속)
class Warrior < Character
  def initialize(name)
    super  # 부모의 initialize 호출
    @hp = 150      # 전사는 HP가 높음
    @attack = 20   # 전사는 공격력도 높음
  end

  def berserk!
    @attack *= 2
    puts "#{@name}의 광전사 모드! 공격력 2배!"
  end
end

warrior = Warrior.new("전사")
puts warrior.info
warrior.berserk!
puts warrior.info
```

## super 키워드

`super`는 부모 클래스의 같은 이름 메서드를 호출합니다.

```ruby
class Character
  def initialize(name, hp = 100)
    @name = name
    @hp = hp
  end
end

class Mage < Character
  def initialize(name)
    super(name, 80)  # 부모에게 인자 전달
    @mp = 100        # 마법사 전용 속성
  end
end

# super 변형
# super      - 같은 인자 그대로 전달
# super()    - 인자 없이 호출
# super(a,b) - 특정 인자만 전달
```

## 메서드 오버라이드

자식 클래스에서 부모 메서드를 **재정의**할 수 있습니다:

```ruby
class Character
  def attack(target)
    puts "#{@name}의 일반 공격!"
  end
end

class Mage < Character
  def attack(target)
    puts "#{@name}의 마법 공격! ✨"
    # 부모의 attack도 호출하고 싶다면:
    # super
  end
end
```

## 모듈 (Module)

모듈은 **메서드의 모음**입니다. 직접 인스턴스화할 수 없습니다.

### 믹스인 (Mixin)으로 사용

```ruby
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

## include vs extend

| 방식 | 효과 | 사용 |
|------|------|------|
| `include` | 인스턴스 메서드로 추가 | `object.method` |
| `extend` | 클래스 메서드로 추가 | `Class.method` |

```ruby
module Greetable
  def greet
    "안녕하세요!"
  end
end

class Person
  include Greetable  # 인스턴스 메서드
end

class Robot
  extend Greetable   # 클래스 메서드
end

person = Person.new
puts person.greet    # OK - 인스턴스에서 호출

puts Robot.greet     # OK - 클래스에서 호출
# Robot.new.greet    # Error!
```

## 네임스페이스로서의 모듈

관련 클래스들을 그룹화할 수 있습니다:

```ruby
module Game
  class Player
    attr_reader :name

    def initialize(name)
      @name = name
    end
  end

  class Monster
    attr_reader :name

    def initialize(name)
      @name = name
    end
  end

  class Item
    attr_reader :name

    def initialize(name)
      @name = name
    end
  end
end

# 사용
player = Game::Player.new("용사")
monster = Game::Monster.new("고블린")
item = Game::Item.new("포션")
```

## 실용 예제: 직업 시스템

```ruby
# 공통 모듈
module Attackable
  def basic_attack(target)
    damage = @attack
    puts "#{@name}의 기본 공격! #{damage} 데미지!"
    damage
  end
end

module Healable
  def heal_self(amount)
    @hp = [@hp + amount, @max_hp].min
    puts "#{@name}의 HP #{amount} 회복!"
  end
end

# 기본 캐릭터
class Character
  include Attackable

  attr_reader :name, :hp, :attack

  def initialize(name)
    @name = name
    @hp = 100
    @max_hp = 100
    @attack = 10
  end
end

# 전사 직업
class Warrior < Character
  def initialize(name)
    super
    @hp = @max_hp = 150
    @attack = 20
  end

  def berserk!
    @attack *= 2
    @hp -= 20
    puts "#{@name}의 광전사 모드!"
  end
end

# 마법사 직업
class Mage < Character
  include Healable

  def initialize(name)
    super
    @hp = @max_hp = 80
    @mp = 100
  end

  def fireball(target)
    if @mp >= 20
      @mp -= 20
      damage = 50
      puts "#{@name}의 파이어볼! #{damage} 마법 데미지!"
      damage
    else
      puts "마나가 부족합니다!"
      0
    end
  end
end

# 힐러 직업
class Healer < Character
  include Healable

  def initialize(name)
    super
    @mp = 80
  end

  def heal_other(target, amount)
    if @mp >= 15
      @mp -= 15
      target.instance_variable_set(:@hp,
        [target.hp + amount, target.instance_variable_get(:@max_hp)].min)
      puts "#{@name}이(가) #{target.name}의 HP를 #{amount} 회복!"
    else
      puts "마나가 부족합니다!"
    end
  end
end

# 사용 예시
puts "=== 직업 시스템 테스트 ==="

warrior = Warrior.new("강철검사")
mage = Mage.new("불의마법사")
healer = Healer.new("빛의사제")

puts "\n[전사]"
warrior.basic_attack(nil)
warrior.berserk!
warrior.basic_attack(nil)

puts "\n[마법사]"
mage.basic_attack(nil)
mage.fireball(nil)
mage.heal_self(20)

puts "\n[힐러]"
healer.basic_attack(nil)
healer.heal_other(warrior, 30)
```

## 연습 문제

### 문제 1: 몬스터 계층 구조

- `Monster` 기본 클래스
- `Slime` (HP 낮음, 분열 능력)
- `Dragon` (HP 높음, 불 브레스)
- `Ghost` (회피 확률 높음)

### 문제 2: 능력 모듈

- `Flyable` - fly 메서드
- `Swimmable` - swim 메서드
- `Magical` - cast_spell 메서드

이 모듈들을 조합하여 다양한 몬스터를 만드세요.

## 정리

| 개념 | 설명 | 예시 |
|------|------|------|
| 상속 | 부모 클래스 기능 물려받기 | `class Child < Parent` |
| super | 부모 메서드 호출 | `super` |
| 모듈 | 메서드 모음 | `module Attackable` |
| include | 인스턴스 메서드로 추가 | `include Attackable` |
| extend | 클래스 메서드로 추가 | `extend Utility` |
| :: | 네임스페이스 접근 | `Game::Player` |

## 다음 챕터

[Chapter 10: Bundler와 Gem — Ruby의 보물 창고](../chapter10-bundler-gems/)
