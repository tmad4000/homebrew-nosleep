class Nosleep < Formula
  desc "Keep your Mac awake (even with the lid closed) — a friendly wrapper for pmset"
  homepage "https://github.com/tmad4000/nosleep"
  url "https://github.com/tmad4000/nosleep/archive/refs/tags/v1.4.0.tar.gz"
  sha256 "c2fa1b80de60e9cffd1d32cd1bade1e57651db6f5bf1479775ebb70fa9c2dbd1"
  license "MIT"
  version "1.4.0"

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
