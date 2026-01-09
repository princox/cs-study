# Chapter 4: 반복문 — 던전 탐험 루프

# === while 루프 ===
puts "=== while 루프 ==="
count = 1

while count <= 5
  puts "카운트: #{count}"
  count += 1
end

# === until 루프 ===
puts "\n=== until 루프 ==="
count = 1

until count > 5
  puts "카운트: #{count}"
  count += 1
end

# === loop do ... break ===
puts "\n=== loop do ... break ==="
monster_hp = 50

puts "👹 몬스터 등장! HP: #{monster_hp}"

loop do
  damage = rand(10..20)
  monster_hp -= damage
  puts "⚔️ #{damage} 데미지! 몬스터 HP: #{[monster_hp, 0].max}"

  break if monster_hp <= 0
  sleep 0.3  # 짧은 대기
end

puts "🎉 몬스터 처치!"

# === times ===
puts "\n=== times ==="
5.times do |i|
  puts "#{i}번째 반복"
end

# 한 줄 버전
puts "\n한 줄 times:"
3.times { |i| puts "#{i}!" }

# === each ===
puts "\n=== each ==="
monsters = ["슬라임", "고블린", "오크"]

monsters.each do |monster|
  puts "#{monster}이(가) 나타났다!"
end

# 해시 순회
puts "\n해시 순회:"
player = { name: "용사", hp: 100, attack: 15 }

player.each do |key, value|
  puts "#{key}: #{value}"
end

# === upto / downto ===
puts "\n=== upto ==="
1.upto(5) { |n| puts n }

puts "\n=== downto (카운트다운) ==="
5.downto(1) { |n| puts "#{n}..." }
puts "발사! 🚀"

# === Numbered Parameters ===
puts "\n=== Numbered Parameters (_1, _2) ==="

# 기존 방식
puts "기존 방식:"
[1, 2, 3].each { |n| puts n * 2 }

# Numbered Parameters
puts "\nNumbered Parameters:"
[1, 2, 3].each { puts _1 * 2 }

# 해시에서
puts "\n해시에서 _1, _2:"
{ a: 1, b: 2, c: 3 }.each { puts "#{_1} => #{_2}" }

# === 주사위 굴리기 ===
puts "\n=== 🎲 주사위 5번 굴리기 ==="
rolls = 5.times.map { rand(1..6) }
puts "결과: #{rolls.join(', ')}"
puts "합계: #{rolls.sum}"
puts "평균: #{rolls.sum.to_f / rolls.size}"

# === 루프 제어 ===
puts "\n=== break ==="
(1..10).each do |n|
  break if n > 5
  puts n
end

puts "\n=== next ==="
(1..5).each do |n|
  next if n == 3
  puts n
end

# === 미니 실습: 6이 나올 때까지 주사위 굴리기 ===
puts "\n=== 6이 나올 때까지 주사위 굴리기 ==="
attempt = 0

loop do
  attempt += 1
  result = rand(1..6)

  print "#{attempt}번째 시도: #{result}"

  if result == 6
    puts " 🎉 성공!"
    break
  else
    puts " 다시..."
  end
end

puts "총 #{attempt}번 만에 성공!"
