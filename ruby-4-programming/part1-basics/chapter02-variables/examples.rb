# Chapter 2: 변수 — 게임 캐릭터의 스탯 만들기

# === 기본 변수 할당 ===
player_name = "용사"
player_hp = 100
player_attack = 15
player_gold = 0

puts "=== 플레이어 스탯 ==="
puts "이름: #{player_name}"
puts "HP: #{player_hp}"
puts "공격력: #{player_attack}"
puts "골드: #{player_gold}"

# === 문자열 보간 ===
puts "\n=== 문자열 보간 ==="
puts "#{player_name}의 HP: #{player_hp}, 공격력: #{player_attack}"
puts "HP의 절반: #{player_hp / 2}"

# 큰따옴표 vs 작은따옴표
name = "Ruby"
puts "큰따옴표: Hello, #{name}!"  # 보간 작동
puts '작은따옴표: Hello, #{name}!'  # 그대로 출력

# === Ruby 4.0: Set 기본 내장 ===
puts "\n=== Set 사용 ==="
skills = Set["베기", "방어"]
puts "초기 스킬: #{skills.to_a}"

skills.add("마법")
puts "마법 추가: #{skills.to_a}"

skills.add("베기")  # 중복은 무시됨
puts "베기 중복 추가 시도: #{skills.to_a}"

puts "베기 스킬 보유? #{skills.include?("베기")}"

# === 해시로 캐릭터 데이터 관리 ===
puts "\n=== 캐릭터 데이터 (해시) ==="
player = {
  name: "용사",
  hp: rand(80..120),
  attack: rand(10..20),
  skills: Set["베기", "방어"]
}

puts "🎮 #{player[:name]} 탄생!"
puts "   HP: #{player[:hp]} | ATK: #{player[:attack]}"
puts "   스킬: #{player[:skills].to_a.join(', ')}"

# === 미니 실습: 캐릭터 생성기 ===
puts "\n=== 캐릭터 생성기 ==="
print "당신의 이름을 입력하세요: "
# name = gets.chomp  # 실제 실행 시 주석 해제

# 테스트용 하드코딩
name = "테스트용사"

new_player = {
  name: name,
  hp: rand(80..120),
  attack: rand(10..20),
  skills: Set["베기", "방어"]
}

puts "🎮 #{new_player[:name]} 탄생!"
puts "   HP: #{new_player[:hp]} | ATK: #{new_player[:attack]}"
puts "   스킬: #{new_player[:skills].to_a.join(', ')}"
