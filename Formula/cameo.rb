# Cameo for Apple silicon Macs, from its GitHub release.
class Cameo < Formula
  desc "Play videos as a transparent desktop overlay, with the background removed"
  homepage "https://github.com/evulnet/cameo"
  url "https://github.com/evulnet/cameo/releases/download/v1.1.0-rc.1/cameo-macos-arm64.tar.gz"
  version "1.1.0-rc.1"
  sha256 "af5748fde0730b55a33cae9293bcdf7bd35494776df1c7ec7508c851a543082f"
  license "GPL-3.0-or-later"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "ffmpeg"

  def install
    # Cameo finds its models, sample and scripts next to itself, so it all goes together,
    # with a launcher script on the PATH (a symlink would leave them behind).
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"cameo"
  end

  def caveats
    <<~EOS
      Run `cameo` for the launcher, or `cameo play VIDEO` to play one.
      MatAnyone 2 (optional, cleaner edges) is set up from the launcher, or with
        #{opt_libexec}/scripts/setup-matanyone2.sh
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cameo --version")
  end
end
