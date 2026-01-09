# 로깅 시스템
require "logger"

class AppLogger
  def initialize
    log_path = File.expand_path("~/.desktop_cleaner.log")

    @logger = Logger.new(log_path, "daily")
    @logger.level = Logger::INFO

    @logger.formatter = proc do |severity, datetime, progname, msg|
      "[#{datetime.strftime('%Y-%m-%d %H:%M:%S')}] #{severity}: #{msg}\n"
    end
  end

  def info(message)
    @logger.info(message)
    puts "ℹ️ #{message}"
  end

  def warn(message)
    @logger.warn(message)
    puts "⚠️ #{message}"
  end

  def error(message)
    @logger.error(message)
    puts "❌ #{message}"
  end

  def success(message)
    @logger.info("[SUCCESS] #{message}")
    puts "✅ #{message}"
  end
end
