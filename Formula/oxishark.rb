# Homebrew formula for the oxishark and oxiwatch command-line programs.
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
      url "https://github.com/vchernoy/oxishark/releases/download/v0.2.0/oxishark-aarch64-apple-darwin.tar.gz"
      sha256 "e1bc172d17b610118f89f8144f9e140433d294794a8fce4a6eaa641a27ee3c95"
    end
    on_intel do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.2.0/oxishark-x86_64-apple-darwin.tar.gz"
      sha256 "bd2ea786f35dcdcfcdc4cf6487d9ebb49b5ded05ab8fcc661293b804dba49c2e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.2.0/oxishark-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6b0c23e915ddf8e9e26a78411880f63cff231116441f13e62b83f38bbbf77aa6"
    end
    on_intel do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.2.0/oxishark-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8f70a261fafd552b94a174c741ee122986062163ec06c060d5863f45fb8ad603"
    end
  end

  def install
    bin.install "oxishark", "oxiwatch"
  end

  test do
    # A pre-release (0.1.0-rc.1) reports the plain crate version; the commit follows it.
    %w[oxishark oxiwatch].each do |program|
      output = shell_output("#{bin}/#{program} --version")
      assert_match "#{program} #{version.major_minor_patch} (", output
    end
  end
end
