Tabby
======
[![Gem Version](https://img.shields.io/gem/v/tabby-cli)](https://rubygems.org/gems/tabby-cli)

Backup your Safari tab groups with Tabby.

Safari tab groups are an awesome way to manage your bookmarks. But, unfortunately at the moment, Safari does not provide a way to backup bookmarks stored within tab groups.

So let's fix that.

Tabby can:
- Export tab groups as HTML
- Export tab groups as CSV
- Export tab groups from default profile
- Export tab groups from all other profiles
- Export tab groups in current order (including tab order within groups)

**New:** _[Tabby is now available as a macOS app!](https://littletabby.app)_

## Installation

### 1. Install ruby
Unfortunately, macOS includes an outdated version of Ruby, so you will need to install a modern version of Ruby (3.3 or higher) to use Tabby.

If you need to install ruby, follow this guide:
https://gorails.com/setup/macos/27-golden-gate

### 2. Enable full disk permissions for Terminal app
1. Open System Settings.
2. Select Privacy & Security settings.
3. Select Full Disk Access.
4. Add Terminal app if not listed.
5. Enable Full Disk Access for Terminal app.

### 3. Install tabby
1. Open your terminal app.
2. Run `gem install tabby-cli` to install tabby.
3. Run `tabby` to export your tab groups to the desktop.

Upgrading from an older version? Tabby used to be a script you ran with `ruby tabby.rb`. Now it's a gem, so just run `tabby` from any directory.

### 4. Optional steps
- Need to customize the export location? Add this flag: `--out file/path`
  ```
  tabby --out ~/Library/Backup
  ```
- Need to export a different `SafariTabs.db` file? Add this flag: `--db path/to/SafariTabs.db`
  ```
  tabby --db ~/Backups/SafariTabs.db
  ```
- Need to export tabs from the Safari Technology Preview app? Add this flag: `-stp`
  ```
  tabby -stp
  ```
- Need a reminder of the options? Run `tabby help`.
- Need to backup your tab groups on a daily basis? Write a cron task that runs tabby. Use the full path from `which tabby`, since cron doesn't load your shell's Ruby setup, and give `/usr/sbin/cron` Full Disk Access too.
  ```
  0 9 * * * /Users/you/.rbenv/shims/tabby --out ~/Library/Backup
  ```

## Feedback
Have a suggestion? Your feedback is welcome! Feel free to open an issue or PR.

(Tabby is brought to you by Sebbie.)

![Sebbie](sebbie.jpg)
