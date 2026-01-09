# Chapter 6: 메서드 — 반복되는 코드를 함수로!

# === 기본 메서드 ===
puts "=== 기본 메서드 ==="

def greet
  puts "안녕하세요!"
end

greet

# === 매개변수 ===
puts "\n=== 매개변수 ==="

def greet_with_name(name)
  puts "안녕하세요, #{name}님!"
end

greet_with_name("철수")
greet_with_name("영희")

# 여러 매개변수
def attack(attacker, target, damage)
  puts "#{attacker}가 #{target}에게 #{damage} 데미지!"
end

attack("용사", "고블린", 25)

# === 반환값 ===
puts "\n=== 반환값 ==="

# 명시적 return
def add_explicit(a, b)
  return a + b
end

# 암묵적 반환 (Ruby 스타일)
def add(a, b)
  a + b
end

puts "3 + 5 = #{add(3, 5)}"

# 여러 값 반환
def divmod(a, b)
  [a / b, a % b]
end

quotient, remainder = divmod(10, 3)
puts "10 / 3 = 몫: #{quotient}, 나머지: #{remainder}"

# === 기본값 매개변수 ===
puts "\n=== 기본값 매개변수 ==="

def greet_default(name = "손님")
  puts "안녕하세요, #{name}님!"
end

greet_default("철수")
greet_default

def create_character(name, hp = 100, attack = 10)
  { name: name, hp: hp, attack: attack }
end

hero = create_character("용사")
boss = create_character("드래곤", 500, 50)

puts "영웅: #{hero}"
puts "보스: #{boss}"

# === 키워드 매개변수 ===
puts "\n=== 키워드 매개변수 ==="

def create_character_kw(name:, hp: 100, attack: 10)
  { name: name, hp: hp, attack: attack }
end

hero = create_character_kw(name: "용사", attack: 15)
boss = create_character_kw(hp: 500, name: "드래곤", attack: 50)

puts "영웅: #{hero}"
puts "보스: #{boss}"

# === ? 메서드 (boolean 반환) ===
puts "\n=== ? 메서드 ==="

def alive?(hp)
  hp > 0
end

puts "HP 50 alive? #{alive?(50)}"
puts "HP 0 alive? #{alive?(0)}"

def can_afford?(player_gold, price)
  player_gold >= price
end

puts "150골드로 100골드 아이템 구매 가능? #{can_afford?(150, 100)}"
puts "50골드로 100골드 아이템 구매 가능? #{can_afford?(50, 100)}"

# === ! 메서드 (원본 변경) ===
puts "\n=== ! 메서드 ==="

def level_up!(character)
  character[:level] += 1
  character[:hp] += 20
  character[:attack] += 5

  puts "🎊 레벨 업! Lv.#{character[:level]}"
  puts "   HP: #{character[:hp]}, ATK: #{character[:attack]}"
end

hero = { name: "용사", level: 1, hp: 100, attack: 15 }
puts "레벨업 전: #{hero}"
level_up!(hero)
puts "레벨업 후: #{hero}"

# === 전투 시스템 ===
puts "\n=== 전투 시스템 ==="

def calculate_damage(base_attack, critical_chance: 0.1)
  is_critical = rand < critical_chance
  damage = is_critical ? base_attack * 2 : base_attack
  { damage: damage, critical: is_critical }
end

def perform_attack(attacker, target)
  result = calculate_damage(attacker[:attack])
  target[:hp] -= result[:damage]

  critical_text = result[:critical] ? "💥 크리티컬! " : ""
  puts "#{critical_text}#{attacker[:name]}의 공격! #{result[:damage]} 데미지!"
  puts "#{target[:name]}의 남은 HP: #{[target[:hp], 0].max}"
end

player = { name: "용사", hp: 100, attack: 20 }
monster = { name: "고블린", hp: 50, attack: 10 }

perform_attack(player, monster)
perform_attack(player, monster)

# === 미니 실습: 레벨업 시스템 ===
puts "\n=== 미니 실습: 레벨업 시스템 ==="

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
gain_exp!(hero, 40)  # 레벨업 발생!
