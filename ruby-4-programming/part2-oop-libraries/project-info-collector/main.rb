#!/usr/bin/env ruby
# 🤖 나만의 비서 - 실시간 정보 수집기
# Ruby 4.0 기준
# Part 2 메인 프로젝트

require_relative "lib/sources/weather"
require_relative "lib/sources/exchange"
require_relative "lib/formatters/terminal"
require "tty-prompt"
require "tty-spinner"

module InfoCollector
  class App
    def initialize
      @weather = Weather.new(city: "서울")
      @exchange = Exchange.new
      @formatter = TerminalFormatter.new
    end

    def run
      puts "🤖 나만의 비서를 시작합니다..."
      sleep 1

      loop do
        data = fetch_all_data
        @formatter.render(data)

        choice = show_menu

        case choice
        when :refresh
          next
        when :city
          change_city
        when :quit
          puts "안녕히 가세요! 👋"
          break
        end
      end
    end

    private

    def fetch_all_data
      spinner = TTY::Spinner.new("[:spinner] 정보 수집 중...", format: :dots)
      spinner.auto_spin

      data = {
        weather: @weather.fetch,
        exchange: @exchange.fetch
      }

      spinner.success("완료!")
      sleep 0.5
      data
    end

    def show_menu
      prompt = TTY::Prompt.new

      prompt.select("무엇을 할까요?") do |menu|
        menu.choice "🔄 새로고침", :refresh
        menu.choice "📍 도시 변경 (현재: #{@weather.city})", :city
        menu.choice "👋 종료", :quit
      end
    end

    def change_city
      prompt = TTY::Prompt.new
      cities = InfoCollector::Weather::CITIES.keys

      city = prompt.select("도시를 선택하세요:", cities)
      @weather.city = city
      puts "📍 #{city}로 변경되었습니다!"
      sleep 1
    end
  end
end

# 실행
if __FILE__ == $0
  InfoCollector::App.new.run
end
