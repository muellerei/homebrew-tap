class Tokentempo < Formula
  desc "Forecasts the weekly and 5-hour limits of a Claude subscription"
  homepage "https://github.com/muellerei/tokentempo"
  url "https://github.com/muellerei/tokentempo/releases/download/v0.3.0/tokentempo-0.3.0.tar.gz"
  sha256 "bc0005cd9dca0bf4448a260c979624de73e4dc433567bf74d68502c6d1718f99"
  license "MIT"

  depends_on :macos

  # The app, built and signed by the release workflow (ad hoc, with a fixed identifier). Nothing is compiled here.
  resource "app" do
    url "https://github.com/muellerei/tokentempo/releases/download/v0.3.0/TokenTempo-0.3.0-universal.zip"
    sha256 "a26eeae01ab33d5b11201a5afec6a13212ee4559e44f327c3693a01372871732"
  end

  def install
    libexec.install "src", "skills"
    # Homebrew has already changed into TokenTempo.app, the only directory in the zip. The formula signs nothing:
    # a new signature would change the app's identity and drop its login item.
    resource("app").stage { (libexec/"TokenTempo.app").install "Contents" }
    # Own entry point: the Cleaner only makes files in bin executable, and `src/cli.py` is not one. A
    # Python is named on purpose, because `#!/usr/bin/env python3` would find the Command Line Tools stub first.
    (bin/"tokentempo").write <<~SH
      #!/bin/bash
      for PY in "#{HOMEBREW_PREFIX}/bin/python3" "/usr/bin/python3"; do
        [ -x "$PY" ] && exec "$PY" "#{libexec}/src/cli.py" "$@"
      done
      echo "tokentempo: no Python 3.9+ found" >&2; exit 127
    SH
  end

  def caveats
    <<~EOS
      Run `tokentempo setup` once, and again after `brew upgrade` to update the app.

      Before `brew uninstall tokentempo`, run `tokentempo teardown`. If you forgot, run
        ~/Library/Application\\ Support/tokentempo/bin/tokentempo teardown
    EOS
  end

  test do
    ENV["TOKENTEMPO_HOME"] = testpath
    system bin/"tokentempo", "--help"
    assert_match "\"version\"", shell_output("#{bin}/tokentempo json --no-costs")
    assert_path_exists libexec/"TokenTempo.app/Contents/Info.plist"
  end
end
