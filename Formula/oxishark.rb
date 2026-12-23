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
      url "https://github.com/vchernoy/oxishark/releases/download/v0.0.3/oxishark-aarch64-apple-darwin.tar.gz"
      sha256 "4517a57e630925f12aae2bb8628e5cf8c51818131b31ed52048e07d392a5c9a1"
    end
    on_intel do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.0.3/oxishark-x86_64-apple-darwin.tar.gz"
      sha256 "099454c0aa6d153eac7b0fa2cd16b61e2a024cdf97e0e60a65fc436bf998290f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.0.3/oxishark-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b4d3d5d7de12248b9b0a322aa61ce823b81a6aae69606f823401806383ab621b"
    end
    on_intel do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.0.3/oxishark-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8d6d5164d4d096c42ff84ebbd29a455373727c998adc3ac381ef3b2e36b00ad2"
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
