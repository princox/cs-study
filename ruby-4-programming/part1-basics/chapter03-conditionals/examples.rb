# Chapter 3: 조건문 — 전투의 승패를 가르다

# === 기본 if/elsif/else ===
puts "=== 기본 조건문 ==="
player_hp = 30

if player_hp > 50
  puts "상태: 양호"
elsif player_hp > 20
  puts "상태: 위험"
else
  puts "상태: 치명적!"
end

# === 비교 연산자 ===
puts "\n=== 비교 연산자 ==="
hp = 75
max_hp = 100

puts "hp == max_hp: #{hp == max_hp}"
puts "hp != max_hp: #{hp != max_hp}"
puts "hp < max_hp: #{hp < max_hp}"
puts "hp > 50: #{hp > 50}"
puts "hp <= 100: #{hp <= 100}"
puts "hp >= 0: #{hp >= 0}"

# === 논리 연산자 ===
puts "\n=== 논리 연산자 ==="
hp = 50
mp = 30
is_poisoned = true

# AND
if hp > 0 && mp > 0
  puts "전투 가능 (HP와 MP 모두 있음)"
end

# OR
if hp <= 0 || is_poisoned
  puts "치료가 필요합니다 (HP 없거나 중독)"
end

# NOT
is_alive = true
puts "살아있음!" if !false
puts "죽었음..." if !is_alive == false

# === Ruby 4.0: 줄 시작 논리 연산자 ===
puts "\n=== Ruby 4.0 줄 시작 논리 연산자 ==="
player_hp = 30
monster_hp = 0

if player_hp > 0
   && monster_hp <= 0
  puts "🎉 승리!"
elsif player_hp <= 0
  puts "💀 패배..."
else
  puts "⚔️ 전투 계속!"
end

# === unless ===
puts "\n=== unless ==="
hp = 0

unless hp > 0
  puts "게임 오버 (unless 사용)"
end

# === 후위 조건문 ===
puts "\n=== 후위 조건문 ==="
damage = 30
puts "피해를 입었습니다!" if damage > 0
puts "크리티컬!" if rand < 0.5  # 50% 확률

# === 삼항 연산자 ===
puts "\n=== 삼항 연산자 ==="
hp = 30
status = hp > 50 ? "양호" : "위험"
puts "상태: #{status}"

base_damage = 20
is_critical = rand < 0.3
actual_damage = is_critical ? base_damage * 2 : base_damage
puts "데미지: #{actual_damage} #{is_critical ? '(크리티컬!)' : ''}"

# === case/when ===
puts "\n=== case/when ==="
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

# === Pattern Matching (맛보기) ===
puts "\n=== Pattern Matching ==="
choices = ["가위", "바위", "보"]
computer = choices.sample
player = choices.sample  # 테스트용 랜덤

puts "플레이어: #{player}, 컴퓨터: #{computer}"

result = case [player, computer]
         in [a, a]
           "🤝 무승부!"
         in ["가위", "보"] | ["바위", "가위"] | ["보", "바위"]
           "🎉 승리!"
         else
           "😢 패배..."
         end

puts result
