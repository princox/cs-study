# 파일 이동기 - 안전한 파일 정리
require "fileutils"

class FileMover
  def initialize(base_path, logger: nil)
    @base_path = File.expand_path(base_path)
    @logger = logger
    @results = { moved: 0, failed: 0, folders_created: [] }
  end

  def organize(categorized_files)
    categorized_files.each do |category, files|
      next if files.empty?

      folder_name = FileScanner::CATEGORY_NAMES[category]
      dest_folder = File.join(@base_path, folder_name)

      # 폴더 생성
      unless Dir.exist?(dest_folder)
        FileUtils.mkdir_p(dest_folder)
        @results[:folders_created] << folder_name
        log("폴더 생성: #{folder_name}")
      end

      # 파일 이동
      files.each do |file|
        move_file(file[:path], dest_folder)
      end
    end

    @results
  end

  private

  def move_file(source, dest_folder)
    filename = File.basename(source)
    dest = File.join(dest_folder, filename)

    # 중복 파일 처리
    if File.exist?(dest)
      base = File.basename(filename, ".*")
      ext = File.extname(filename)
      counter = 1

      while File.exist?(dest)
        dest = File.join(dest_folder, "#{base}_#{counter}#{ext}")
        counter += 1
      end
    end

    FileUtils.mv(source, dest)
    @results[:moved] += 1
    log("이동: #{filename} → #{File.basename(dest_folder)}/")

  rescue Errno::EACCES
    @results[:failed] += 1
    log("실패 (권한 없음): #{filename}", :error)
  rescue Errno::ENOENT
    @results[:failed] += 1
    log("실패 (파일 없음): #{filename}", :error)
  rescue => e
    @results[:failed] += 1
    log("실패: #{filename} - #{e.message}", :error)
  end

  def log(message, level = :info)
    return unless @logger

    case level
    when :error
      @logger.error(message)
    else
      @logger.info(message)
    end
  end
end
