class Tokentempo < Formula
  desc "Forecasts the weekly and 5-hour limits of a Claude subscription"
  homepage "https://github.com/muellerei/tokentempo"
  url "https://github.com/muellerei/tokentempo/releases/download/v0.2.0/tokentempo-0.2.0.tar.gz"
  sha256 "7fe1c9ebdb04bf722d0ba152cc9aad867c411ce17790e8dc30845c3cfa36e661"
  license "MIT"

  depends_on :macos

  def install
    libexec.install "src", "skills"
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
      Run `tokentempo setup` once.

      Before `brew uninstall tokentempo`, run `tokentempo teardown`. If you forgot, run
        ~/Library/Application\\ Support/tokentempo/bin/tokentempo teardown
    EOS
  end

  test do
    ENV["TOKENTEMPO_HOME"] = testpath
    system bin/"tokentempo", "--help"
    assert_match "\"version\"", shell_output("#{bin}/tokentempo json --no-costs")
  end
end
