# Homebrew formula for the oxishark CLI.
#
# This file is a template. The release workflow (.github/workflows/release.yml) replaces the
# {{...}} placeholders with the release version (the tag without its v) and the SHA-256 of each
# archive from SHA256SUMS (tools/release/fill_formula.py), fails if any placeholder is left, and
# attaches the result to the GitHub Release as oxishark.rb. Publishing copies that file unchanged
# to Formula/oxishark.rb in https://github.com/vchernoy/homebrew-oxishark. Do not edit the
# published copy by hand.
class Oxishark < Formula
  desc "Packet analyzer in safe Rust whose dissected fields are checked against tshark"
  homepage "https://oxishark.org/"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.0.1-rc.1/oxishark-aarch64-apple-darwin.tar.gz"
      sha256 "a935c43a9aa9d25b5f0d6e5935777ff4887e04d86800218152ae5ec4a33794e7"
    end
    on_intel do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.0.1-rc.1/oxishark-x86_64-apple-darwin.tar.gz"
      sha256 "5274c5cf720b94f24a016ede2404b10d56acd0ff3b0cfdcb0240c05c7edec1bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.0.1-rc.1/oxishark-aarch64-unknown-linux-musl.tar.gz"
      # Homebrew misreads the version from this file name ("64-unknown-linux-musl"); macOS
      # names are read correctly, and brew audit rejects a redundant version there.
      version "0.0.1-rc.1"
      sha256 "08dc21e0d9486ae27ca0dd847bc79e2c237941abcbcd578784d5987c328aef30"
    end
    on_intel do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.0.1-rc.1/oxishark-x86_64-unknown-linux-musl.tar.gz"
      # Homebrew misreads the version from this file name ("64-unknown-linux-musl"); macOS
      # names are read correctly, and brew audit rejects a redundant version there.
      version "0.0.1-rc.1"
      sha256 "ce17475b6bc07b62cde75307b9e43ed933e6b2e50bf383a730b5cb2e061f04be"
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
