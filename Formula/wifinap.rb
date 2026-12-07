class Wifinap < Formula
  desc "Switch Wi-Fi, Bluetooth and sound off when the MacBook lid closes"
  homepage "https://github.com/muellerei/wifinap"
  url "https://github.com/muellerei/wifinap/releases/download/v0.1.0-beta.2/wifinap-0.1.0-beta.2.tar.gz"
  sha256 "fe1cad2f3c27c5bd7ca4bc66b8d01af42100173518827b8ba67e39ee26670fe5"
  license "MIT"
  head "https://github.com/muellerei/wifinap.git", branch: "main"

  depends_on :macos

  def install
    # Homebrew's build sandbox does not allow SwiftPM to start its own.
    system "swift", "build", "--disable-sandbox", "-c", "release", "--product", "wifinap"
    # Signing again binds the embedded Info.plist (Bluetooth usage text) to the program,
    # the same step as `make build`.
    system "codesign", "--force", "-s", "-", ".build/release/wifinap"
    bin.install ".build/release/wifinap"
  end

  def caveats
    <<~EOS
      wifinap runs as a LaunchAgent in your login session. To start it:
        wifinap install

      After `brew upgrade wifinap`, run `wifinap install` again so the
      service restarts with the new program.

      Before `brew uninstall wifinap`, run `wifinap uninstall`: it restores
      what is remembered and removes the LaunchAgent.
    EOS
  end

  test do
    assert_equal "wifinap #{version}", shell_output("#{bin}/wifinap --version").strip
    assert_match "Info.plist entries=", shell_output("codesign -dvv #{bin}/wifinap 2>&1")
  end
end
