#!/usr/bin/env ruby
# 🎮 Ruby Roguelike Mini Game
# Ruby 4.0 기준
# Part 1 메인 프로젝트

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
        heal_amount = potion[:effect]
        player[:hp] = [player[:hp] + heal_amount, player[:max_hp]].min
        puts "🧪 #{potion[:name]} 사용! HP가 #{heal_amount} 회복! (현재: #{player[:hp]})"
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

    else
      puts "⚠️ 올바른 선택지를 입력하세요 (1, 2, 3)"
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
    puts "   HP, ATK, DEF 상승!"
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
    press_enter
    result = battle(player, MONSTERS.last)
    if result == :victory
      puts "\n🏆 보스 처치! 다음 구역으로 이동합니다."
    end
    result

  when :treasure
    item = ITEMS.sample
    puts "\n💎 보물 상자 발견! #{item[:name]} 획득!"
    player[:inventory] << item.dup
    :continue

  when :trap
    damage = rand(5..15)
    player[:hp] -= damage
    puts "\n💀 함정! #{damage} 데미지를 받았습니다! (HP: #{[player[:hp], 0].max})"
    player[:hp] <= 0 ? :defeat : :continue

  when :rest
    heal = rand(10..25)
    player[:hp] = [player[:hp] + heal, player[:max_hp]].min
    puts "\n🏕️ 휴식 공간 발견! HP #{heal} 회복! (HP: #{player[:hp]})"
    :continue

  when :shop
    puts "\n🏪 상인을 만났습니다!"
    puts "   [1] 체력 포션 (30G)"
    puts "   [2] 대형 체력 포션 (50G)"
    puts "   [3] 떠난다"
    print "선택: "

    case gets.chomp
    when "1"
      if player[:gold] >= 30
        player[:gold] -= 30
        player[:inventory] << ITEMS[0].dup
        puts "   ✅ 체력 포션 구매!"
      else
        puts "   ❌ 골드가 부족합니다!"
      end
    when "2"
      if player[:gold] >= 50
        player[:gold] -= 50
        player[:inventory] << ITEMS[1].dup
        puts "   ✅ 대형 체력 포션 구매!"
      else
        puts "   ❌ 골드가 부족합니다!"
      end
    end
    :continue
  end
end

def show_inventory(player)
  puts "\n📦 인벤토리:"
  if player[:inventory].empty?
    puts "   (비어있음)"
  else
    player[:inventory].each.with_index(1) do |item, i|
      effect_text = case item[:type]
                    when :potion then "+#{item[:effect]} HP"
                    when :buff then "+#{item[:effect]} ATK"
                    else ""
                    end
      puts "   #{i}. #{item[:name]} (#{effect_text})"
    end
  end
end

def show_game_result(player, cleared)
  puts "\n" + "=" * 40
  if cleared
    puts "   🏆 축하합니다! 던전 클리어! 🏆"
  else
    puts "   💀 Game Over... 💀"
  end
  puts "=" * 40
  puts "\n📊 최종 기록:"
  puts "   이름: #{player[:name]}"
  puts "   레벨: #{player[:level]}"
  puts "   도달 층수: #{player[:floor]}층"
  puts "   획득 골드: #{player[:gold]}G"
  puts "   남은 아이템: #{player[:inventory].size}개"
  puts "=" * 40
end

# ===== 메인 게임 루프 =====
def main
  clear_screen
  puts "=" * 40
  puts "   🎮 RUBY ROGUELIKE ADVENTURE 🎮"
  puts "        ~ Ruby 4.0 Edition ~"
  puts "=" * 40
  puts "\n던전의 최하층까지 내려가 보물을 찾으세요!"
  puts "10층을 클리어하면 승리합니다."
  press_enter

  player = create_character
  game_over = false
  cleared = false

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
        game_over = true
      when :victory, :continue, :escape
        player[:floor] += 1 unless result == :escape

        if player[:floor] > 10
          cleared = true
          game_over = true
        end
      end
      press_enter unless game_over

    when "2"
      show_inventory(player)
      press_enter

    when "3"
      puts "\n게임을 종료합니다."
      game_over = true

    else
      puts "⚠️ 올바른 선택지를 입력하세요 (1, 2, 3)"
      press_enter
    end
  end

  show_game_result(player, cleared)
  puts "\n플레이해 주셔서 감사합니다! 💎"
end

# 게임 시작
main
