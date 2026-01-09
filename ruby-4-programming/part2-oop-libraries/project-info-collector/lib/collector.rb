# 기본 수집기 클래스
require "httpx"
require "json"

module InfoCollector
  class Base
    def fetch
      raise NotImplementedError, "서브클래스에서 구현해야 합니다"
    end

    protected

    def http_get(url, params: {})
      response = if params.empty?
                   HTTPX.get(url)
                 else
                   HTTPX.get(url, params: params)
                 end

      return nil unless response.status == 200
      JSON.parse(response.body)
    rescue HTTPX::Error => e
      { error: "네트워크 오류: #{e.message}" }
    rescue JSON::ParserError
      { error: "JSON 파싱 오류" }
    end
  end
end
