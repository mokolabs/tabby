require "optparse"

module Tabby
  class CLI
    HELP = <<~TEXT.freeze
      Usage: tabby [options]

      Description:
      Backup your Safari tab groups as CSV and HTML

      Examples:
        tabby                               Export to ~/Desktop/tabgroups
        tabby --out ~/Backups               Export to ~/Backups/tabgroups
        tabby --db ~/Backups/SafariTabs.db  Export from a saved SafariTabs.db
        tabby -stp                          Export from Safari Technology Preview

      Options:
        (none)         Export tab groups from Safari
        --db PATH      Export from this SafariTabs.db instead of Safari's
        --out PATH     Write tabgroups/ to this folder (default: ~/Desktop)
        -stp           Export from Safari Technology Preview
        -v, --version  Show the version
        ...
        help           Show this help message
    TEXT

    def self.run(argv)
      new.run(argv)
    end

    def run(argv)
      options = {}
      commands = parser(options).parse(argv)

      if options[:help] || commands == ["help"]
        puts HELP
        return 0
      end
      if options[:version]
        puts VERSION
        return 0
      end
      return usage_error("unknown command: #{commands.join(" ")}") if commands.any?

      db_path = options[:db] ? File.expand_path(options[:db]) : default_db_path(options[:stp])
      output_path = File.expand_path(options[:out] || "~/Desktop")
      Exporter.new(db_path: db_path, output_path: output_path).run
      0
    rescue OptionParser::ParseError => e
      usage_error(e.message)
    rescue Errno::ENOENT
      warn "tabby: no Safari tabs database at #{db_path}. Use --db to point at one."
      1
    rescue Errno::EPERM, Errno::EACCES
      warn "tabby: macOS blocked access to #{db_path}. Give your terminal app Full Disk Access " \
           "in System Settings > Privacy & Security > Full Disk Access."
      1
    end

    private

    def default_db_path(stp)
      app = stp ? "SafariTechnologyPreview" : "Safari"
      File.expand_path("~/Library/Containers/com.apple.#{app}/Data/Library/#{app}/SafariTabs.db")
    end

    def parser(options)
      OptionParser.new do |opts|
        opts.on("--db PATH") { |v| options[:db] = v }
        opts.on("--out PATH") { |v| options[:out] = v }
        opts.on("-stp") { options[:stp] = true }
        opts.on("-v", "--version") { options[:version] = true }
        opts.on("-h", "--help") { options[:help] = true }
      end
    end

    def usage_error(message)
      warn "tabby: #{message}"
      warn ""
      warn HELP
      1
    end
  end
end
