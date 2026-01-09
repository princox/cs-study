# Chapter 1: Ruby 설치와 첫 대화 - 예제 코드
# IRB에서 한 줄씩 실행해보세요!

# === 기본 출력 ===
puts "안녕, Ruby 4.0!"
puts 2 + 2
puts "Ruby" * 3

# === puts, print, p 비교 ===
puts "=== puts ==="
puts "첫 번째 줄"
puts "두 번째 줄"

puts "\n=== print ==="
print "Hello, "
print "World!"
puts  # 줄바꿈

puts "\n=== p (디버깅용) ==="
puts "Hello\nWorld"
p "Hello\nWorld"

# === 숫자 연산 ===
puts "\n=== 숫자 연산 ==="
puts "10 + 3 = #{10 + 3}"
puts "10 - 3 = #{10 - 3}"
puts "10 * 3 = #{10 * 3}"
puts "10 / 3 = #{10 / 3} (정수 나눗셈)"
puts "10.0 / 3 = #{10.0 / 3} (실수 나눗셈)"
puts "10 % 3 = #{10 % 3} (나머지)"
puts "10 ** 3 = #{10 ** 3} (거듭제곱)"

# === 문자열 연산 ===
puts "\n=== 문자열 연산 ==="
puts "Hello, " + "World!"
puts "Ruby" * 3
puts "Hello".length

# === 미니 실습: 운세 뽑기 ===
puts "\n=== 오늘의 운세 ==="
puts ["대길", "중길", "소길", "흉"].sample
