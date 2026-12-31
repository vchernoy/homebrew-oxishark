# Homebrew formula for the oxishark, oxiwatch and oxishark-mcp command-line programs.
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
      url "https://github.com/vchernoy/oxishark/releases/download/v0.3.0/oxishark-aarch64-apple-darwin.tar.gz"
      sha256 "396f95c87cc7b928476c6ecc2e25de6afd071ba0d824590a56f20f3472c01094"
    end
    on_intel do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.3.0/oxishark-x86_64-apple-darwin.tar.gz"
      sha256 "932f63e39fd7c98ae5820febef94124da048afc6be8b3d548c1adacd8c49a512"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.3.0/oxishark-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a88b14e4ef8220d3e54e9daab0efce00a40bac613b2245813338a7ef3f97b2e2"
    end
    on_intel do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.3.0/oxishark-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a2e2a7f091c8ac4a63016f6a87eaaf7d350a84f02f4a96e1abd62ab25f7ddf53"
    end
  end

  def install
    bin.install "oxishark", "oxiwatch", "oxishark-mcp"
  end

  test do
    # A pre-release (0.1.0-rc.1) reports the plain crate version; the commit follows it.
    %w[oxishark oxiwatch oxishark-mcp].each do |program|
      output = shell_output("#{bin}/#{program} --version")
      assert_match "#{program} #{version.major_minor_patch} (", output
    end
  end
end
