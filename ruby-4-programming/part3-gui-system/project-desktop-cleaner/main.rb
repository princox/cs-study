#!/usr/bin/env ruby
# 🧹 스마트 데스크탑 클리너
# Ruby 4.0 기준
# Part 3 메인 프로젝트

require_relative "lib/config"
require_relative "lib/logger"
require_relative "lib/file_scanner"
require_relative "lib/file_mover"
require_relative "ui/main_window"

puts "🧹 스마트 데스크탑 클리너 시작..."
puts "Ruby #{RUBY_VERSION}"

# 앱 실행
app = MainWindow.new
app.launch
