# Releasing the gem

Tabby is published to rubygems.org as `tabby-cli`, and installs a `tabby` command.

## First release

### 1. Commit everything

`rake release` refuses to run if the working tree has uncommitted changes.

### 2. Run the specs on every supported Ruby

Tabby supports Ruby 3.3 and up. Run the suite on the oldest and newest Rubies you have:

```bash
RBENV_VERSION=3.3.7 BUNDLE_FROZEN=true bundle install && RBENV_VERSION=3.3.7 bundle exec rspec
```

```bash
bundle exec rspec
```

`BUNDLE_FROZEN=true` stops the older Ruby from rewriting `Gemfile.lock`.

### 3. Release from `main`

Merge your branch into `main` first. `rake release` tags the commit you're on and pushes that branch to GitHub, so releasing from `main` keeps the tag on `main` and the README's install steps live.

### 4. Sign in to rubygems.org

```bash
gem signin
```

The gemspec sets `rubygems_mfa_required`, so your rubygems.org account needs two-factor authentication turned on for both the website and the API.

### 5. Release

```bash
bundle exec rake release
```

This builds `pkg/tabby-cli-<version>.gem`, tags `v<version>`, pushes the branch and the tag to GitHub, and pushes the gem to rubygems.org. It asks for your two-factor code.

### 6. Check the public install

In a new terminal tab:

```bash
gem install tabby-cli && tabby help
```

## Later releases

1. Bump `VERSION` in `lib/tabby/version.rb`.
2. Run `bundle install` so `Gemfile.lock` picks up the new version.
3. Run the specs on every supported Ruby (step 2 above).
4. Commit, merge into `main`, and run `bundle exec rake release`.
5. If a project installs tabby-cli through its Gemfile, run `bundle update tabby-cli` there and commit its `Gemfile.lock`. Its lockfile pins the old version until you do, so `bundle install` keeps installing it.

## Ruby support

The minimum is Ruby 3.3. Once Ruby 3.x reaches end of life (3.4, the last 3.x release, is expected to reach it in March 2028), raise the minimum to 4.0 in three places:

- `required_ruby_version` in `tabby-cli.gemspec`
- the `ruby` line in `Gemfile`
- "3.3 or higher" in `README.md`

Then drop the 3.x step from these release notes.

## Notes

- The gemspec has no email. RubyGems doesn't require one, so the gem's page lists only the author's name.
- `rake build` writes the gem to `pkg/`, which is gitignored.
- To check what a build would ship before releasing:
  ```bash
  bundle exec rake build && gem spec pkg/tabby-cli-*.gem files
  ```
