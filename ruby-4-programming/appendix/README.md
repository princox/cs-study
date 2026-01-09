# 부록

## A. 학습 로드맵 요약

```
Week 1-3: Part 1 (기초 문법)
├─ Ch 1-3: Ruby 설치, 변수, 조건문
├─ Ch 4-6: 반복문, 배열/해시, 메서드
└─ 🎮 프로젝트: 텍스트 로그라이크 게임

Week 4-6: Part 2 (OOP & 라이브러리)
├─ Ch 7-9: VS Code, 클래스, 상속/모듈
├─ Ch 10-13: Bundler, HTTP, 파싱, Pattern Matching
└─ 🌐 프로젝트: 실시간 정보 수집기

Week 7-8: Part 3 (GUI & 시스템)
├─ Ch 14-16: File I/O, 예외 처리, GUI
├─ Ch 17: 앱 통합 및 마무리
└─ 🖥️ 프로젝트: 스마트 데스크탑 클리너
```

## B. Ruby 4.0 핵심 기능 정리

| 기능 | 설명 | 사용 챕터 |
|------|------|----------|
| `Set` 기본 내장 | `require 'set'` 불필요 | Ch 2 |
| 줄 시작 논리 연산자 | `&&`, `\|\|` 줄바꿈 후 사용 | Ch 3 |
| `instance_variables_to_inspect` | inspect 출력 커스터마이징 | Ch 8 |
| Bundler 4 기본 번들 | 별도 설치 불필요 | Ch 10 |
| Pattern Matching 완전 지원 | `case...in` 구문 | Ch 3, 13 |
| Numbered Parameters | `_1`, `_2` 등 | Ch 4, 5 |

## C. 자주 사용하는 Ruby 메서드

### 문자열 (String)

```ruby
str = "hello ruby"

str.length          # 길이
str.upcase          # 대문자
str.downcase        # 소문자
str.capitalize      # 첫 글자 대문자
str.reverse         # 역순
str.split(" ")      # 분할 → 배열
str.include?("ruby")# 포함 여부
str.gsub("o", "0")  # 치환
str.strip           # 공백 제거
str.chars           # 문자 배열
```

### 배열 (Array)

```ruby
arr = [3, 1, 4, 1, 5]

arr.length          # 길이
arr.first           # 첫 요소
arr.last            # 마지막 요소
arr.push(9)         # 끝에 추가
arr << 2            # 끝에 추가 (같음)
arr.pop             # 마지막 제거
arr.shift           # 첫 번째 제거
arr.unshift(0)      # 앞에 추가
arr.include?(4)     # 포함 여부
arr.sort            # 정렬
arr.reverse         # 역순
arr.uniq            # 중복 제거
arr.compact         # nil 제거
arr.flatten         # 중첩 배열 평탄화
arr.sample          # 랜덤 선택
arr.shuffle         # 섞기
```

### 해시 (Hash)

```ruby
hash = { a: 1, b: 2, c: 3 }

hash.keys           # 키 배열
hash.values         # 값 배열
hash.key?(:a)       # 키 존재 여부
hash.value?(1)      # 값 존재 여부
hash.merge(d: 4)    # 병합
hash.delete(:a)     # 삭제
hash.invert         # 키-값 뒤집기
hash.to_a           # 배열로 변환
```

### 반복 메서드

```ruby
arr = [1, 2, 3, 4, 5]

arr.each { |x| puts x }           # 순회
arr.map { |x| x * 2 }             # 변환
arr.select { |x| x > 2 }          # 필터 (true만)
arr.reject { |x| x > 2 }          # 필터 (false만)
arr.find { |x| x > 2 }            # 첫 매칭
arr.all? { |x| x > 0 }            # 모두 만족?
arr.any? { |x| x > 4 }            # 하나라도?
arr.none? { |x| x > 5 }           # 아무것도 아닌?
arr.count { |x| x > 2 }           # 조건 만족 개수
arr.sum                            # 합계
arr.reduce(0) { |acc, x| acc + x } # 축약
```

## D. 추천 다음 단계

### 1. Ruby 심화

- **메타프로그래밍**: `method_missing`, `define_method`
- **블록/Proc/Lambda**: 클로저와 고차함수
- **동시성**: Thread, Fiber, Ractor

### 2. Rails 입문

- **MVC 패턴**: Model-View-Controller 이해
- **ActiveRecord**: ORM과 데이터베이스
- **RESTful API**: 웹 서비스 설계

### 3. 실전 프로젝트 아이디어

| 프로젝트 | 배우는 것 |
|---------|----------|
| 개인 블로그 | Rails, DB, 인증 |
| REST API 서버 | HTTP, JSON, 인증 |
| CLI 도구 모음 | 파일 처리, 자동화 |
| 웹 스크래퍼 | HTTP, 파싱, 스케줄링 |
| Discord/Slack 봇 | API, 이벤트 처리 |

## E. 유용한 리소스

### 공식 문서

- [Ruby 공식](https://www.ruby-lang.org/ko/)
- [Ruby-Doc](https://ruby-doc.org/)
- [RubyGems](https://rubygems.org/)

### 학습 사이트

- [Ruby Koans](http://rubykoans.com/) - TDD로 배우기
- [Exercism Ruby Track](https://exercism.org/tracks/ruby) - 연습 문제
- [RubyMonk](https://rubymonk.com/) - 대화형 튜토리얼

### 커뮤니티

- [Ruby Korea](https://ruby-korea.github.io/)
- [Reddit r/ruby](https://www.reddit.com/r/ruby/)
- [Stack Overflow Ruby](https://stackoverflow.com/questions/tagged/ruby)

---

> 💬 **강사의 한마디**
>
> "프로그래밍은 문법을 외우는 게 아니라, 만들고 싶은 것을 만들어가는 과정입니다.
> 이 커리큘럼의 모든 예제는 '왜 이걸 배워야 하지?'라는 질문에 답할 수 있도록 설계했습니다.
>
> 게임을 만들면서 조건문이 왜 필요한지 느끼고,
> 정보 수집기를 만들면서 클래스가 왜 편한지 깨닫고,
> 데스크탑 앱을 완성하면서 '나도 개발자구나!'라는 자신감을 얻으세요.
>
> Ruby의 매력은 '인간 친화적인 문법'입니다.
> 코드를 읽으면 마치 영어 문장처럼 읽히죠.
> 이 과정을 마치면 Rails라는 더 넓은 세계가 기다리고 있습니다. 화이팅! 💎"

---

*Ruby 4.0 기준 | 2026년 1월 업데이트*
