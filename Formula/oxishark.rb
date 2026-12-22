# Homebrew formula for the oxishark CLI.
#
# This file is a template. The release workflow (.github/workflows/release.yml) replaces the
# {{...}} placeholders with the release version (the tag without its v) and the SHA-256 of each
# archive from SHA256SUMS (tools/release/fill_formula.py), fails if any placeholder is left, and
# attaches the result to the GitHub Release as oxishark.rb. Publishing copies that file unchanged
# to Formula/oxishark.rb in https://github.com/vchernoy/homebrew-oxishark. Do not edit the
# published copy by hand.
#
# Lines marked PRERELEASE-ONLY are kept only for a pre-release: Homebrew reads a pre-release
# version from a Linux archive URL as "64-unknown-linux-musl", but reads vX.Y.Z correctly, and
# brew audit rejects a version line it can read from the URL. fill_formula.py removes the marker.
class Oxishark < Formula
  desc "Packet analyzer in safe Rust whose dissected fields are checked against tshark"
  homepage "https://oxishark.org/"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.0.1-rc.2/oxishark-aarch64-apple-darwin.tar.gz"
      sha256 "0f8141e1d539a5abb18a6b22c35a317133dba6a88e59bced19a242ab54f73770"
    end
    on_intel do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.0.1-rc.2/oxishark-x86_64-apple-darwin.tar.gz"
      sha256 "4d4cf2362ed0fe7c2e92310abcd96ddb8d75c30e51c1890a46eb9803091b7073"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.0.1-rc.2/oxishark-aarch64-unknown-linux-musl.tar.gz"
      version "0.0.1-rc.2"
      sha256 "2a672a3753458cf77bc298ae74482cb74616178722245fe644583be23d92b097"
    end
    on_intel do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.0.1-rc.2/oxishark-x86_64-unknown-linux-musl.tar.gz"
      version "0.0.1-rc.2"
      sha256 "3d3caa099f38198bae7d73e943280b920db0e18836f6e9053f27b9ba1a353b70"
    end
  end

  def install
    bin.install "oxishark"
  end

  test do
    # A pre-release (0.1.0-rc.1) reports the plain crate version.
    output = shell_output("#{bin}/oxishark --version").strip
    assert_equal "oxishark #{version.major_minor_patch}", output
  end
end
