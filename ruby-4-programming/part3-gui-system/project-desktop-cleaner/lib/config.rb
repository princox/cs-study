# 설정 관리
require "yaml"

class AppConfig
  CONFIG_PATH = File.expand_path("~/.desktop_cleaner.yml")

  DEFAULTS = {
    "target_folder" => "~/Desktop",
    "auto_create_folders" => true,
    "show_confirmation" => true
  }

  def self.load
    if File.exist?(CONFIG_PATH)
      YAML.load_file(CONFIG_PATH) || DEFAULTS
    else
      save(DEFAULTS)
      DEFAULTS
    end
  rescue => e
    puts "설정 로드 실패: #{e.message}"
    DEFAULTS
  end

  def self.save(config)
    File.write(CONFIG_PATH, config.to_yaml)
  rescue => e
    puts "설정 저장 실패: #{e.message}"
  end

  def self.get(key)
    load[key.to_s]
  end

  def self.set(key, value)
    config = load
    config[key.to_s] = value
    save(config)
  end
end
