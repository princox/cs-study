# 파일 스캐너 - 확장자별 파일 분류
class FileScanner
  CATEGORIES = {
    images: %w[.jpg .jpeg .png .gif .webp .svg .bmp .ico],
    documents: %w[.pdf .doc .docx .xls .xlsx .ppt .pptx .txt .md .rtf],
    videos: %w[.mp4 .mov .avi .mkv .wmv .flv .webm],
    audio: %w[.mp3 .wav .flac .aac .ogg .wma],
    archives: %w[.zip .rar .7z .tar .gz .bz2],
    code: %w[.rb .py .js .ts .html .css .json .yml .yaml .xml]
  }

  CATEGORY_NAMES = {
    images: "이미지",
    documents: "문서",
    videos: "영상",
    audio: "음악",
    archives: "압축파일",
    code: "코드",
    others: "기타"
  }

  CATEGORY_ICONS = {
    images: "📷",
    documents: "📄",
    videos: "🎬",
    audio: "🎵",
    archives: "📦",
    code: "💻",
    others: "📁"
  }

  def initialize(path)
    @path = File.expand_path(path)
  end

  def scan
    return { error: "폴더가 존재하지 않습니다" } unless Dir.exist?(@path)

    files = Dir.glob(File.join(@path, "*")).select { File.file?(_1) }

    categorized = Hash.new { |h, k| h[k] = [] }

    files.each do |file|
      ext = File.extname(file).downcase
      category = find_category(ext)

      categorized[category] << {
        path: file,
        name: File.basename(file),
        ext: ext,
        size: File.size(file),
        category: category
      }
    end

    categorized
  end

  def self.category_display_name(category)
    "#{CATEGORY_ICONS[category]} #{CATEGORY_NAMES[category]}"
  end

  private

  def find_category(ext)
    CATEGORIES.each do |category, extensions|
      return category if extensions.include?(ext)
    end
    :others
  end
end
