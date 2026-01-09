# 환율 정보 수집기
require_relative "../collector"

module InfoCollector
  class Exchange < Base
    API_URL = "https://open.er-api.com/v6/latest/USD"

    def fetch
      data = http_get(API_URL)

      case data
      in { rates: { "KRW" => krw, "JPY" => jpy, "EUR" => eur } }
        {
          usd_krw: krw.round(2),
          jpy_krw: (krw / jpy * 100).round(2),  # 100엔당
          eur_krw: (krw / eur).round(2)
        }
      in { error: message }
        { error: message }
      in nil
        { error: "응답 없음" }
      else
        { error: "환율 정보 조회 실패" }
      end
    end
  end
end
