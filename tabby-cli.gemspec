require_relative "lib/tabby/version"

Gem::Specification.new do |s|
  s.name        = "tabby-cli"
  s.version     = Tabby::VERSION
  s.summary     = "Backup your Safari tab groups."
  s.description = "Tabby exports macOS Safari tab groups to CSV and HTML, including tab groups " \
                  "from every Safari profile, in their current order. Installs a `tabby` command."
  s.authors     = ["Patrick Crowley"]
  s.homepage    = "https://github.com/mokolabs/tabby"
  s.license     = "MIT"
  s.metadata    = {
    "source_code_uri"       => "https://github.com/mokolabs/tabby",
    "bug_tracker_uri"       => "https://github.com/mokolabs/tabby/issues",
    "rubygems_mfa_required" => "true"
  }

  s.files         = Dir["lib/**/*.rb", "exe/*", "README.md", "LICENSE"]
  s.bindir        = "exe"
  s.executables   = ["tabby"]
  s.require_paths = ["lib"]

  s.required_ruby_version = ">= 3.3"

  s.add_dependency "csv"
  s.add_dependency "htmlbeautifier"
  s.add_dependency "markaby"
  s.add_dependency "sqlite3"
end
