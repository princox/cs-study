# Part 1 메인 프로젝트: 텍스트 로그라이크 미니 게임

## 프로젝트 개요

플레이어가 던전을 탐험하며 랜덤 몬스터와 전투하고, 아이템을 수집하며, 최종 보스를 처치하는 **턴제 RPG 게임**입니다.

Part 1에서 배운 모든 개념을 하나의 게임에 통합합니다:
- 변수와 해시로 캐릭터/몬스터 데이터 관리
- 조건문으로 전투 승패 판정
- 반복문으로 게임 루프 구현
- 배열로 인벤토리 관리
- 메서드로 코드 모듈화

## 구현 기능

1. **캐릭터 생성**: 이름 입력, 랜덤 스탯 부여
2. **던전 탐험**: 매 턴마다 랜덤 이벤트 (몬스터/보물/함정/상점)
3. **전투 시스템**: HP, 공격, 방어, 도망 선택지
4. **인벤토리**: 포션 사용, 아이템 관리
5. **보스전**: 5층마다 보스 등장
6. **게임 오버/클리어**: 결과 리포트 출력

## 파일 구조

```
project-roguelike-game/
├── README.md          # 프로젝트 설명
├── game.rb            # 메인 게임 파일
└── game_simple.rb     # 단순화 버전 (학습용)
```

## 실행 방법

```bash
cd project-roguelike-game
ruby game.rb
```

## 게임 플레이 예시

```
========================================
   🎮 RUBY ROGUELIKE ADVENTURE 🎮
        ~ Ruby 4.0 Edition ~
========================================

던전의 최하층까지 내려가 보물을 찾으세요!

[Enter를 눌러 계속...]

🧙 당신의 이름을 입력하세요: 철수

========================================
철수 | Lv.1 | 1층
HP: 100/100 | ATK: 17 | DEF: 6
EXP: 0/100 | 💰 50G
📦 아이템: 0개
========================================

🚪 1층 탐험 중...
[1] 탐험하기  [2] 인벤토리  [3] 게임 종료
선택: 1

👹 고블린 등장! (HP: 50)

[1] 공격  [2] 포션 사용  [3] 도망
선택: 1

⚔️ 17 데미지! (적 HP: 33)
🔥 고블린의 반격! 5 데미지! (내 HP: 95)
```

## 학습 포인트

### 1. 데이터 구조 (해시)

```ruby
# 게임 데이터를 해시로 관리
MONSTERS = [
  { name: "슬라임", hp: 30, attack: 5, exp: 10, gold: 5 },
  { name: "고블린", hp: 50, attack: 10, exp: 20, gold: 15 },
]

player = {
  name: name,
  hp: 100,
  max_hp: 100,
  attack: 15,
  inventory: []
}
```

### 2. 조건문 활용

```ruby
# 전투 선택지 처리
case gets.chomp
when "1"
  # 공격 로직
when "2"
  # 포션 사용
when "3"
  # 도망
end

# 크리티컬 판정
is_critical = rand < 0.15
damage = is_critical ? damage * 2 : damage
```

### 3. 반복문 (게임 루프)

```ruby
# 메인 게임 루프
until game_over
  show_status(player)
  result = explore(player)

  case result
  when :defeat
    game_over = true
  when :victory
    player[:floor] += 1
  end
end
```

### 4. 메서드 분리

```ruby
def battle(player, monster)
  # 전투 로직
end

def explore(player)
  # 탐험 로직
end

def show_status(player)
  # 상태 표시
end
```

## 확장 아이디어

게임을 완성한 후 도전해보세요:

1. **새 몬스터 추가**: MONSTERS 배열에 추가
2. **새 아이템 추가**: ITEMS 배열에 추가
3. **스킬 시스템**: 마나와 스킬 공격 구현
4. **장비 시스템**: 무기/방어구 착용
5. **저장/불러오기**: 파일로 게임 상태 저장
6. **NPC 대화**: 스토리 요소 추가

## 다음 단계

Part 2에서는 이 게임을 **클래스**로 리팩토링하여 객체지향 프로그래밍을 배웁니다!
