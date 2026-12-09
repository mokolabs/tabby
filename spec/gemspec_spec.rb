require "spec_helper"

RSpec.describe "tabby-cli.gemspec" do
  let(:root) { File.expand_path("..", __dir__) }
  let(:gemspec) { Dir.chdir(root) { Gem::Specification.load("tabby-cli.gemspec") } }

  it "installs the tabby command" do
    expect(gemspec.executables).to eq([ "tabby" ])
    expect(gemspec.files).to include("exe/tabby")
  end

  it "ships every file in lib" do
    lib_files = Dir.chdir(root) { Dir["lib/**/*.rb"] }
    expect(gemspec.files).to include(*lib_files)
  end

  it "requires the same minimum Ruby as the Gemfile" do
    gemfile_ruby = File.read(File.join(root, "Gemfile"))[/^ruby "(.+)"$/, 1]
    expect(gemspec.required_ruby_version).to eq(Gem::Requirement.new(gemfile_ruby))
  end
end
