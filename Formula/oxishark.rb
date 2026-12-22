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
      url "https://github.com/vchernoy/oxishark/releases/download/v0.0.2/oxishark-aarch64-apple-darwin.tar.gz"
      sha256 "f69d2e8405e489900a50e1d8dceb554208c422571c1128d7e44568537e1467b8"
    end
    on_intel do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.0.2/oxishark-x86_64-apple-darwin.tar.gz"
      sha256 "733efae1c4b463f7239ad37d71287c0e6372305f34461d303fedf2f6cb7b9cf4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.0.2/oxishark-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b272679a3f28fdab714305212df2ef41f29a40aecebccc9ea7ccae4091a60b24"
    end
    on_intel do
      url "https://github.com/vchernoy/oxishark/releases/download/v0.0.2/oxishark-x86_64-unknown-linux-musl.tar.gz"
      sha256 "57f0186eb47609c6f57f41bd3ccabbe632c11419628055b727ffed803a511824"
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
