#!/usr/bin/env ruby
# 🎮 Ruby Roguelike - 단순화 버전
# 학습용으로 핵심 로직만 포함

# ===== 게임 데이터 =====
MONSTERS = [
  { name: "슬라임", hp: 30, attack: 5, exp: 10 },
  { name: "고블린", hp: 50, attack: 10, exp: 20 }
]

# ===== 캐릭터 생성 =====
print "이름을 입력하세요: "
name = gets.chomp

player = {
  name: name.empty? ? "용사" : name,
  hp: 100,
  max_hp: 100,
  attack: 15,
  exp: 0,
  level: 1
}

puts "\n🎮 #{player[:name]} 생성 완료!"
puts "HP: #{player[:hp]}, ATK: #{player[:attack]}"

# ===== 전투 함수 =====
def battle(player, monster)
  monster = monster.dup
  puts "\n👹 #{monster[:name]} 등장! (HP: #{monster[:hp]})"

  loop do
    # 플레이어 공격
    damage = player[:attack] + rand(-3..3)
    monster[:hp] -= damage
    puts "⚔️ #{damage} 데미지! (적 HP: #{[monster[:hp], 0].max})"

    break if monster[:hp] <= 0

    # 몬스터 반격
    enemy_damage = monster[:attack] + rand(-2..2)
    player[:hp] -= enemy_damage
    puts "🔥 반격! #{enemy_damage} 데미지! (내 HP: #{[player[:hp], 0].max})"

    return false if player[:hp] <= 0

    sleep 0.5
  end

  # 승리
  puts "🎉 승리! +#{monster[:exp]} EXP"
  player[:exp] += monster[:exp]

  # 레벨업
  if player[:exp] >= 50
    player[:exp] -= 50
    player[:level] += 1
    player[:max_hp] += 10
    player[:hp] = player[:max_hp]
    player[:attack] += 3
    puts "🎊 레벨 업! Lv.#{player[:level]}"
  end

  true
end

# ===== 메인 게임 루프 =====
floor = 1
game_over = false

until game_over
  puts "\n" + "=" * 30
  puts "#{player[:name]} | Lv.#{player[:level]} | #{floor}층"
  puts "HP: #{player[:hp]}/#{player[:max_hp]} | EXP: #{player[:exp]}/50"
  puts "=" * 30

  puts "\n[1] 탐험  [2] 종료"
  print "선택: "

  case gets.chomp
  when "1"
    monster = MONSTERS.sample
    survived = battle(player, monster)

    if survived
      floor += 1
      if floor > 5
        puts "\n🏆 던전 클리어!"
        game_over = true
      end
    else
      puts "\n💀 Game Over..."
      game_over = true
    end

  when "2"
    game_over = true
  end
end

puts "\n최종 기록: Lv.#{player[:level]}, #{floor}층"
puts "감사합니다! 💎"
