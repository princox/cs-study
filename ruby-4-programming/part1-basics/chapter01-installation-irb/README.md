# Chapter 1: Ruby 설치와 첫 대화 (IRB)

## 학습 목표

- Ruby 4.0을 설치한다
- IRB(Interactive Ruby)의 사용법을 익힌다
- `puts`, `print`, `p`의 차이를 이해한다
- 문자열과 숫자의 기본 연산을 수행한다

## Ruby 4.0 설치

### macOS (rbenv 사용)

```bash
# Homebrew로 rbenv 설치
brew install rbenv ruby-build

# 셸 설정에 rbenv 초기화 추가
echo 'eval "$(rbenv init -)"' >> ~/.zshrc
source ~/.zshrc

# Ruby 4.0 설치
rbenv install 4.0.0
rbenv global 4.0.0

# 설치 확인
ruby --version
# => ruby 4.0.0 (2025-12-25 revision ...)
```

### Windows

1. [RubyInstaller](https://rubyinstaller.org/)에서 Ruby 4.0 다운로드
2. 설치 프로그램 실행
3. 명령 프롬프트에서 `ruby --version` 확인

### Linux (Ubuntu/Debian)

```bash
# rbenv 설치
sudo apt update
sudo apt install -y git curl libssl-dev libreadline-dev zlib1g-dev

git clone https://github.com/rbenv/rbenv.git ~/.rbenv
git clone https://github.com/rbenv/ruby-build.git ~/.rbenv/plugins/ruby-build

echo 'export PATH="$HOME/.rbenv/bin:$PATH"' >> ~/.bashrc
echo 'eval "$(rbenv init -)"' >> ~/.bashrc
source ~/.bashrc

# Ruby 4.0 설치
rbenv install 4.0.0
rbenv global 4.0.0
```

## IRB (Interactive Ruby)

IRB는 Ruby 코드를 한 줄씩 입력하고 즉시 결과를 볼 수 있는 대화형 환경입니다.

### IRB 시작하기

```bash
irb
```

```
irb(main):001>
```

이 프롬프트가 나타나면 Ruby 코드를 입력할 준비가 된 것입니다!

### 첫 번째 코드 실행

```ruby
irb(main):001> puts "안녕, Ruby 4.0!"
안녕, Ruby 4.0!
=> nil

irb(main):002> 2 + 2
=> 4

irb(main):003> "Ruby" * 3
=> "RubyRubyRuby"
```

## 출력 메서드: puts, print, p

### puts

- 출력 후 **줄바꿈**을 자동으로 추가
- 가장 많이 사용하는 출력 메서드

```ruby
puts "첫 번째 줄"
puts "두 번째 줄"
# 출력:
# 첫 번째 줄
# 두 번째 줄
```

### print

- 줄바꿈 **없이** 출력
- 연속 출력이 필요할 때 사용

```ruby
print "Hello, "
print "World!"
# 출력: Hello, World!
```

### p

- 객체를 **디버깅용**으로 출력
- 문자열은 따옴표와 함께, 특수문자는 이스케이프 형태로 표시

```ruby
puts "Hello\nWorld"
# 출력:
# Hello
# World

p "Hello\nWorld"
# 출력: "Hello\nWorld"
```

## 기본 연산

### 숫자 연산

```ruby
# 사칙연산
10 + 3   # => 13 (덧셈)
10 - 3   # => 7  (뺄셈)
10 * 3   # => 30 (곱셈)
10 / 3   # => 3  (정수 나눗셈)
10.0 / 3 # => 3.3333... (실수 나눗셈)
10 % 3   # => 1  (나머지)
10 ** 3  # => 1000 (거듭제곱)
```

### 문자열 연산

```ruby
# 문자열 연결
"Hello, " + "World!"  # => "Hello, World!"

# 문자열 반복
"Ruby" * 3  # => "RubyRubyRuby"

# 문자열 길이
"Hello".length  # => 5
```

## 미니 실습: "운세 뽑기 한 줄 코드"

IRB에서 다음 코드를 실행해보세요:

```ruby
puts ["대길", "중길", "소길", "흉"].sample
```

**실행할 때마다 다른 결과가 나옵니다!**

이 한 줄에는 다음 개념이 포함되어 있습니다:
- 배열(`[]`) 생성
- `sample` 메서드로 랜덤 요소 선택
- `puts`로 결과 출력

> Ruby의 매력을 느껴보세요. 배열 + 메서드 체이닝이 이렇게 직관적입니다!

## 연습 문제

### 문제 1: 자기소개 출력

다음 형식으로 자기소개를 출력하는 코드를 작성하세요:

```
이름: [당신의 이름]
나이: [당신의 나이]
취미: [당신의 취미]
```

### 문제 2: 계산기

다음 계산 결과를 예측하고, IRB에서 확인해보세요:

```ruby
100 / 3
100.0 / 3
100 % 3
2 ** 10
```

### 문제 3: 문자열 조작

자신의 이름을 5번 반복 출력하는 코드를 작성하세요.

## 정리

| 개념 | 설명 |
|------|------|
| IRB | 대화형 Ruby 실행 환경 |
| puts | 줄바꿈 포함 출력 |
| print | 줄바꿈 없이 출력 |
| p | 디버깅용 출력 |
| `+`, `-`, `*`, `/`, `%`, `**` | 숫자 연산자 |
| `+`, `*` | 문자열 연결, 반복 |

## 다음 챕터

[Chapter 2: 변수 — 게임 캐릭터의 스탯 만들기](../chapter02-variables/)
