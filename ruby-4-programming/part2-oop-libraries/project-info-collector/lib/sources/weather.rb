# 날씨 정보 수집기
require_relative "../collector"

module InfoCollector
  class Weather < Base
    API_URL = "https://api.open-meteo.com/v1/forecast"

    CITIES = {
      "서울" => [37.5665, 126.9780],
      "부산" => [35.1796, 129.0756],
      "제주" => [33.4996, 126.5312],
      "대전" => [36.3504, 127.3845],
      "광주" => [35.1595, 126.8526]
    }

    def initialize(city: "서울")
      @city = city
      @lat, @lon = CITIES[city] || CITIES["서울"]
    end

    def city=(new_city)
      @city = new_city
      @lat, @lon = CITIES[new_city] || CITIES["서울"]
    end

    def city
      @city
    end

    def fetch
      data = http_get(API_URL, params: {
        latitude: @lat,
        longitude: @lon,
        current_weather: true
      })

      case data
      in { current_weather: { temperature:, windspeed:, weathercode: } }
        {
          city: @city,
          temperature: temperature,
          windspeed: windspeed,
          condition: weather_condition(weathercode)
        }
      in { error: message }
        { error: message }
      in nil
        { error: "응답 없음" }
      else
        { error: "데이터 파싱 실패" }
      end
    end

    private

    def weather_condition(code)
      case code
      when 0 then "☀️ 맑음"
      when 1..3 then "⛅ 구름 조금"
      when 45, 48 then "🌫️ 안개"
      when 51..55 then "🌧️ 이슬비"
      when 61..65 then "🌧️ 비"
      when 71..75 then "🌨️ 눈"
      when 95..99 then "⛈️ 뇌우"
      else "❓ 알 수 없음"
      end
    end
  end
end
