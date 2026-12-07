class Nosleep < Formula
  desc "Keep your Mac awake (even with the lid closed) — a friendly wrapper for pmset"
  homepage "https://github.com/tmad4000/nosleep"
  url "https://github.com/tmad4000/nosleep/archive/refs/tags/v1.3.0.tar.gz"
  sha256 "b7943c6831cb79bf7f785849b58f86be72147d423b702270d0ca2996f5b1849f"
  license "MIT"
  version "1.3.0"

  depends_on :macos

  def install
    bin.install "nosleep.sh" => "nosleep"
    bin.install_symlink "nosleep" => "nsl"
  end

  def caveats
    <<~EOS
      One-time setup (grants passwordless pmset, nothing else):
        nosleep --setup

      Try it:
        nosleep --status
        nosleep --on
        nosleep --off

      Uninstall (removes binary + sudoers rule, re-enables sleep):
        nosleep --uninstall
        brew uninstall nosleep
    EOS
  end

  test do
    assert_match "nosleep #{version}", shell_output("#{bin}/nosleep --version")
  end
end
