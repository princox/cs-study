# 메인 윈도우 UI
require "glimmer-dsl-libui"

class MainWindow
  include Glimmer

  def initialize
    @target_path = File.expand_path(AppConfig.get("target_folder") || "~/Desktop")
    @scan_result = nil
    @logger = AppLogger.new
  end

  def launch
    window("🧹 스마트 데스크탑 클리너", 500, 450) {
      margined true

      vertical_box {
        # 헤더
        horizontal_box {
          stretchy false

          label("정리할 폴더:") {
            stretchy false
          }

          entry { |e|
            @path_entry = e
            text @target_path

            on_changed do
              @target_path = e.text
            end
          }

          button("📁 선택") {
            stretchy false

            on_clicked do
              folder = open_folder
              if folder
                @target_path = folder
                @path_entry.text = folder
                AppConfig.set("target_folder", folder)
              end
            end
          }
        }

        horizontal_separator { stretchy false }

        # 스캔 버튼
        button("🔍 파일 스캔") {
          stretchy false

          on_clicked do
            scan_files
          end
        }

        # 결과 영역
        group("스캔 결과") {
          @result_area = multiline_entry {
            read_only true
            text "폴더를 선택하고 '파일 스캔' 버튼을 클릭하세요."
          }
        }

        horizontal_separator { stretchy false }

        # 액션 버튼들
        horizontal_box {
          stretchy false

          button("✨ 정리 시작") {
            on_clicked do
              organize_files
            end
          }

          button("📊 통계") {
            on_clicked do
              show_statistics
            end
          }

          button("❌ 종료") {
            on_clicked do
              @logger.info("앱 종료")
              exit 0
            end
          }
        }
      }
    }.show
  end

  private

  def scan_files
    unless Dir.exist?(@target_path)
      msg_box_error("오류", "폴더가 존재하지 않습니다: #{@target_path}")
      return
    end

    @logger.info("스캔 시작: #{@target_path}")

    scanner = FileScanner.new(@target_path)
    @scan_result = scanner.scan

    if @scan_result[:error]
      @result_area.text = "❌ #{@scan_result[:error]}"
      return
    end

    # 결과 표시
    output = []
    total = 0

    @scan_result.each do |category, files|
      next if files.empty?

      display_name = FileScanner.category_display_name(category)
      output << "#{display_name}: #{files.size}개"
      files.first(3).each { output << "  - #{_1[:name]}" }
      output << "  ... 외 #{files.size - 3}개" if files.size > 3
      output << ""
      total += files.size
    end

    if total == 0
      @result_area.text = "정리할 파일이 없습니다! 🎉"
      @scan_result = nil
    else
      output.unshift("📊 총 #{total}개 파일 발견\n")
      @result_area.text = output.join("\n")
    end

    @logger.info("스캔 완료: #{total}개 파일")
  end

  def organize_files
    unless @scan_result && !@scan_result.empty?
      msg_box_error("오류", "먼저 파일을 스캔해주세요.")
      return
    end

    total = @scan_result.values.flatten.size

    # 확인 - LibUI에서는 간단한 확인만 가능
    @logger.info("정리 시작: #{total}개 파일")

    # 정리 실행
    mover = FileMover.new(@target_path, logger: @logger)
    results = mover.organize(@scan_result)

    # 결과 표시
    report = [
      "✅ 정리 완료!",
      "",
      "📊 결과 요약:",
      "  - 이동된 파일: #{results[:moved]}개",
      "  - 실패: #{results[:failed]}개"
    ]

    if results[:folders_created].any?
      report << "  - 생성된 폴더: #{results[:folders_created].join(', ')}"
    end

    @result_area.text = report.join("\n")
    @scan_result = nil

    @logger.success("정리 완료: #{results[:moved]}개 이동, #{results[:failed]}개 실패")
    msg_box("완료", "파일 정리가 완료되었습니다! 🎉")
  end

  def show_statistics
    unless Dir.exist?(@target_path)
      msg_box_error("오류", "폴더가 존재하지 않습니다")
      return
    end

    files = Dir.glob(File.join(@target_path, "*")).select { File.file?(_1) }
    total_size = files.sum { File.size(_1) }

    stats = [
      "📊 폴더 통계: #{@target_path}",
      "",
      "파일 개수: #{files.size}개",
      "총 크기: #{format_size(total_size)}"
    ]

    if files.any?
      largest = files.max_by { File.size(_1) }
      stats << "가장 큰 파일: #{File.basename(largest)} (#{format_size(File.size(largest))})"
    end

    msg_box("폴더 통계", stats.join("\n"))
  end

  def format_size(bytes)
    units = ["B", "KB", "MB", "GB"]
    unit_index = 0

    size = bytes.to_f
    while size >= 1024 && unit_index < units.size - 1
      size /= 1024
      unit_index += 1
    end

    "#{size.round(2)} #{units[unit_index]}"
  end
end
