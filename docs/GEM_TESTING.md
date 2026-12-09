# Testing the gem

Run these from the repo root.

## 1. Run the specs

```bash
bundle exec rspec
```

## 2. Run the command without installing it

```bash
bundle exec exe/tabby help
```

```bash
bundle exec exe/tabby --out ~/Desktop/tabby-test
```

The second command exports your real Safari tab groups into `~/Desktop/tabby-test/tabgroups`. Without `--out`, tabby writes to `~/Desktop/tabgroups` and overwrites any export already there.

## 3. Install it the way users will get it

```bash
bundle exec rake install
```

This builds the gem and installs it into your current Ruby. Then `tabby` works from any folder:

```bash
cd ~ && tabby --version && tabby --out ~/Desktop/tabby-test
```

If your shell says `tabby: command not found`, run `rbenv rehash` and try again.

If you have a shell alias or function named `tabby`, it runs instead of the gem. Use `command tabby` to skip it while testing, or check what `tabby` points to with `type tabby`.

Check the error messages:

```bash
tabby --db /nope; echo "exit=$?"
```

```bash
tabby --bogus
```

Both print a one-line error and exit with status 1.

Uninstall when you're done:

```bash
gem uninstall tabby-cli
```

Don't skip this. RubyGems keeps a copy of the local build in its cache, and a later `gem install tabby-cli` for the same version number installs that cached copy instead of downloading the published gem. Uninstalling removes the cached copy too.
