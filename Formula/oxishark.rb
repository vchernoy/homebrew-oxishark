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
      url "https://github.com/vchernoy/oxishark/releases/download/v0.0.4/oxishark-aarch64-apple-darwin.tar.gz"
      sha256 "677213366679799c17cadb5f2bc33d42f9b115f7d8e205f7cb7602b9677198cb"
    end
    on_intel do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.0.4/oxishark-x86_64-apple-darwin.tar.gz"
      sha256 "78512b742758428b1ad9da5550da2bc061c5fa107ffc0beee1ba01036ce5398e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.0.4/oxishark-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dc60ff88fdb6be112acfa8366fa9426e36dac1cd4542256b4a438c26cb972436"
    end
    on_intel do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.0.4/oxishark-x86_64-unknown-linux-musl.tar.gz"
      sha256 "255b5063d3dafa77a833ae8d5fc982152b3bfcaaa7cccd9f97bf77ed3de05065"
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
