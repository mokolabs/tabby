require "csv"
require "fileutils"
require "htmlbeautifier"
require "markaby"
require "sqlite3"
require "tempfile"

module Tabby
  class Exporter
    PERSONAL_QUERY = "SELECT id, title FROM bookmarks WHERE type = 1 AND parent = 0 AND subtype == 0 AND num_children > 0 AND hidden == 0 ORDER BY id DESC".freeze
    PROFILES_QUERY = "SELECT id, title FROM bookmarks WHERE subtype = '2' and title != ''".freeze

    def initialize(db_path:, output_path:)
      @db_path = db_path
      @base = File.join(output_path, "tabgroups")
    end

    def run
      # Copy the database first so Safari's open file is never touched
      temporary = Tempfile.new("SafariTabs.db")
      FileUtils.cp(@db_path, temporary.path)
      FileUtils.mkdir_p(@base)

      @db = SQLite3::Database.open(temporary.path)
      profiles.each { |profile, query| export_profile(profile, @db.execute(query)) }
      @db.close
    ensure
      temporary&.close
      temporary&.unlink
    end

    private

    def bookmarks_for(group_id)
      @db.execute("SELECT title, url FROM bookmarks WHERE parent = #{group_id} AND title NOT IN ('TopScopedBookmarkList', 'Untitled', 'Start Page') ORDER BY order_index ASC")
    end

    def export_profile(profile, tab_groups)
      directory = File.join(@base, profile.to_s)
      FileUtils.mkdir_p(directory)
      write_csv(File.join(directory, "bookmarks.csv"), tab_groups)
      write_html(File.join(directory, "bookmarks.html"), profile, tab_groups)
    end

    def profiles
      others = @db.execute(PROFILES_QUERY).map do |id, title|
        [title.downcase.to_sym, "SELECT id, title FROM bookmarks WHERE parent = #{id} AND subtype == 0 AND num_children > 0 ORDER BY id DESC"]
      end
      [[:personal, PERSONAL_QUERY]] + others
    end

    def write_csv(path, tab_groups)
      CSV.open(path, "w") do |csv|
        csv << ["Tab Group", "Bookmark", "URL"]
        tab_groups.each do |id, group|
          bookmarks_for(id).each { |name, url| csv << [group, name, url] }
        end
      end
    end

    def write_html(path, profile, tab_groups)
      mab = Markaby::Builder.new
      tab_groups.each do |id, group|
        bookmarks = bookmarks_for(id)
        mab.dt { h3 group }
        mab.dd do
          mab.dl do
            bookmarks.each do |name, url|
              mab.dt { mab.a name, href: url }
            end
          end
        end
      end

      File.open(path, "w") do |html|
        html.puts <<~HTML
          <!DOCTYPE NETSCAPE-Bookmark-file-1>
          <META HTTP-EQUIV="Content-Type" CONTENT="text/html; charset=UTF-8">
          <TITLE>#{profile.capitalize} Bookmarks</TITLE>
          <H1>#{profile.capitalize} Bookmarks</H1>
        HTML
        html.puts HtmlBeautifier.beautify(mab.to_s, tab_width: 2)
      end
    end
  end
end
