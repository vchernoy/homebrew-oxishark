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
      url "https://github.com/vchernoy/oxishark/releases/download/v0.1.0/oxishark-aarch64-apple-darwin.tar.gz"
      sha256 "dd31c78ba377e46225de08f3b71e368c437f953c1144221b4bb8d3f64a16f7b3"
    end
    on_intel do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.1.0/oxishark-x86_64-apple-darwin.tar.gz"
      sha256 "a45aa19d95ce127476355f50ca102bfd217951637e1911aa4cae91e35ecc5bcf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.1.0/oxishark-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d748fc9041a014a2af5635f5fe6da64f1ba5885eab9a92465f0848870cdb15d0"
    end
    on_intel do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.1.0/oxishark-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7f51060e262bba5bc0cde35e0baea5e91b43727080cccb2c7029ca0e0bc1ebe0"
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
