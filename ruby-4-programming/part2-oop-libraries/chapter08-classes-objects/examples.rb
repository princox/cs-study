# Chapter 8: 클래스와 객체 - 예제 코드

# === 기본 클래스 ===
puts "=== 기본 클래스 ==="

class Monster
  def initialize(name, hp, attack)
    @name = name
    @hp = hp
    @attack = attack
  end

  def info
    "#{@name} - HP: #{@hp}, ATK: #{@attack}"
  end
end

goblin = Monster.new("고블린", 50, 10)
puts goblin.info

# === attr_* 사용 ===
puts "\n=== attr_* 사용 ==="

class Player
  attr_reader :name
  attr_accessor :hp, :level

  def initialize(name)
    @name = name
    @hp = 100
    @level = 1
  end
end

player = Player.new("용사")
puts "이름: #{player.name}"
puts "HP: #{player.hp}"

player.hp = 80
player.level = 5
puts "변경 후 - HP: #{player.hp}, Level: #{player.level}"

# === 인스턴스 메서드 ===
puts "\n=== 인스턴스 메서드 ==="

class Creature
  attr_reader :name, :hp

  def initialize(name, hp)
    @name = name
    @hp = hp
    @max_hp = hp
  end

  def alive?
    @hp > 0
  end

  def take_damage(amount)
    @hp = [0, @hp - amount].max
    puts "#{@name}이(가) #{amount} 데미지! (HP: #{@hp}/#{@max_hp})"
  end

  def heal(amount)
    @hp = [@hp + amount, @max_hp].min
    puts "#{@name} HP #{amount} 회복! (HP: #{@hp}/#{@max_hp})"
  end
end

creature = Creature.new("슬라임", 30)
creature.take_damage(15)
puts "살아있나? #{creature.alive?}"
creature.heal(10)

# === to_s 오버라이드 ===
puts "\n=== to_s 오버라이드 ==="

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

  def attack!(target)
    damage = @attack + rand(-3..3)
    target.hp -= damage
    puts "#{@name}의 공격! #{target.name}에게 #{damage} 데미지!"
  end
end

hero = Character.new(name: "용사", hp: 120, attack: 15)
slime = Character.new(name: "슬라임", hp: 30, attack: 5)

puts hero
puts slime

hero.attack!(slime)
puts "공격 후: #{slime}"

# === Ruby 4.0: instance_variables_to_inspect ===
puts "\n=== Ruby 4.0: instance_variables_to_inspect ==="

class SecretMonster
  attr_reader :name, :hp

  def initialize(name, hp)
    @name = name
    @hp = hp
    @secret_weakness = "불"  # 비밀!
    @internal_id = rand(1000)
  end

  # Ruby 4.0에서 지원
  def instance_variables_to_inspect
    [:@name, :@hp]  # 이것만 표시
  end
end

# Note: Ruby 4.0에서만 작동
# secret = SecretMonster.new("미스터리", 100)
# p secret  # => #<SecretMonster @name="미스터리" @hp=100>

# === 미니 실습 ===
puts "\n=== 미니 실습: 전투 시뮬레이션 ==="

class BattleCharacter
  attr_accessor :name, :hp, :attack

  def initialize(name:, hp:, attack:)
    @name = name
    @hp = hp
    @max_hp = hp
    @attack = attack
  end

  def alive?
    @hp > 0
  end

  def attack!(target)
    damage = [@attack + rand(-3..3), 1].max
    target.hp -= damage
    puts "#{@name} → #{target.name}: #{damage} 데미지!"
  end

  def to_s
    "[#{@name}] HP: #{@hp}/#{@max_hp}, ATK: #{@attack}"
  end
end

hero = BattleCharacter.new(name: "용사", hp: 100, attack: 20)
monster = BattleCharacter.new(name: "오크", hp: 80, attack: 15)

puts "전투 시작!"
puts hero
puts monster
puts "-" * 30

round = 0
while hero.alive? && monster.alive?
  round += 1
  puts "\n라운드 #{round}"
  hero.attack!(monster)
  monster.attack!(hero) if monster.alive?
  puts hero
  puts monster
end

puts "\n" + "=" * 30
winner = hero.alive? ? hero.name : monster.name
puts "#{winner} 승리!"
