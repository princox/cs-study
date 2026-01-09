# Chapter 5: 배열과 해시 — 인벤토리 시스템

# === 배열 기초 ===
puts "=== 배열 기초 ==="
inventory = ["검", "방패", "포션", "열쇠"]

puts "전체: #{inventory}"
puts "첫 번째: #{inventory[0]}"
puts "마지막: #{inventory[-1]}"
puts "범위: #{inventory[0..2]}"

# === 배열 조작 ===
puts "\n=== 배열 조작 ==="
items = ["검"]
items.push("방패")
items << "포션"
items.unshift("헬멧")
puts "추가 후: #{items}"

items.pop
items.shift
puts "제거 후: #{items}"

# === 유용한 배열 메서드 ===
puts "\n=== 유용한 메서드 ==="
items = ["검", "방패", "포션", "검", "열쇠"]

puts "포션 포함? #{items.include?("포션")}"
puts "방패 인덱스: #{items.index("방패")}"
puts "검 개수: #{items.count("검")}"
puts "중복 제거: #{items.uniq}"
puts "정렬: #{items.sort}"
puts "역순: #{items.reverse}"
puts "랜덤: #{items.sample}"

# === 해시 기초 ===
puts "\n=== 해시 기초 ==="
player = { name: "용사", hp: 100, attack: 15 }

puts "이름: #{player[:name]}"
puts "HP: #{player[:hp]}"

player[:defense] = 10
player[:hp] = 80
puts "수정 후: #{player}"

puts "키 목록: #{player.keys}"
puts "값 목록: #{player.values}"

# === 심볼 vs 문자열 ===
puts "\n=== 심볼 vs 문자열 ==="
puts "문자열 ID: #{"name".object_id}, #{"name".object_id}"
puts "심볼 ID: #{:name.object_id}, #{:name.object_id}"

# === each ===
puts "\n=== each ==="
["검", "방패", "포션"].each do |item|
  puts "#{item}을(를) 발견했다!"
end

puts "\n해시 순회:"
{ name: "용사", hp: 100 }.each do |key, value|
  puts "#{key}: #{value}"
end

# === map ===
puts "\n=== map ==="
numbers = [1, 2, 3, 4, 5]
doubled = numbers.map { |n| n * 2 }
puts "원본: #{numbers}"
puts "2배: #{doubled}"

# Numbered Parameter
squared = numbers.map { _1 ** 2 }
puts "제곱: #{squared}"

# === select ===
puts "\n=== select ==="
numbers = [1, 2, 3, 4, 5, 6]
evens = numbers.select { _1.even? }
odds = numbers.select { _1.odd? }
puts "짝수: #{evens}"
puts "홀수: #{odds}"

# === find ===
puts "\n=== find ==="
items = [
  { name: "검", type: :weapon },
  { name: "포션", type: :potion },
  { name: "방패", type: :armor }
]

potion = items.find { _1[:type] == :potion }
puts "찾은 포션: #{potion[:name]}"

# === reject ===
puts "\n=== reject ==="
numbers = [1, 2, 3, 4, 5]
without_evens = numbers.reject { _1.even? }
puts "짝수 제외: #{without_evens}"

# === 인벤토리 시스템 ===
puts "\n=== 인벤토리 시스템 ==="
inventory = []

inventory << { name: "체력 포션", type: :potion, effect: 30 }
inventory << { name: "녹슨 검", type: :weapon, attack: 5 }
inventory << { name: "가죽 갑옷", type: :armor, defense: 3 }

puts "📦 인벤토리:"
inventory.each.with_index(1) { puts "  #{_1}. #{_2[:name]}" }

potions = inventory.select { _1[:type] == :potion }
puts "\n🧪 포션 목록: #{potions.map { _1[:name] }.join(', ')}"

weapon = inventory.find { _1[:type] == :weapon }
puts "⚔️ 장착 가능한 무기: #{weapon[:name]} (ATK +#{weapon[:attack]})"

# === 미니 실습: 상점 시스템 ===
puts "\n=== 🏪 상점 시스템 ==="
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
