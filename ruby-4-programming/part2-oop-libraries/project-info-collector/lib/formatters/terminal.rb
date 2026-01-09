# 터미널 출력 포맷터
require "pastel"

module InfoCollector
  class TerminalFormatter
    def initialize
      @pastel = Pastel.new
    end

    def render(data)
      clear_screen
      print_header
      print_weather(data[:weather])
      print_exchange(data[:exchange])
      print_footer
    end

    private

    def clear_screen
      system("clear") || system("cls")
    end

    def print_header
      puts @pastel.bold.cyan("╔══════════════════════════════════════════╗")
      puts @pastel.bold.cyan("║     🤖 나만의 비서 - 실시간 정보 수집기      ║")
      puts @pastel.bold.cyan("╚══════════════════════════════════════════╝")
      puts
    end

    def print_weather(weather)
      puts @pastel.bold.yellow("🌤️ 날씨 정보")

      if weather[:error]
        puts "   #{@pastel.red(weather[:error])}"
      else
        puts "   📍 #{weather[:city]}"
        puts "   #{weather[:condition]}"
        puts "   기온: #{@pastel.green("#{weather[:temperature]}°C")}"
        puts "   풍속: #{weather[:windspeed]} km/h"
      end
      puts
    end

    def print_exchange(exchange)
      puts @pastel.bold.yellow("💱 환율 정보")

      if exchange[:error]
        puts "   #{@pastel.red(exchange[:error])}"
      else
        puts "   1 USD = #{@pastel.green(format_currency(exchange[:usd_krw]))}원"
        puts "   100 JPY = #{@pastel.green(format_currency(exchange[:jpy_krw]))}원"
        puts "   1 EUR = #{@pastel.green(format_currency(exchange[:eur_krw]))}원"
      end
      puts
    end

    def print_footer
      puts @pastel.dim("마지막 업데이트: #{Time.now.strftime('%Y-%m-%d %H:%M:%S')}")
      puts
    end

    def format_currency(amount)
      # 천 단위 콤마
      amount.to_s.reverse.gsub(/(\d{3})(?=\d)/, '\\1,').reverse
    end
  end
end
