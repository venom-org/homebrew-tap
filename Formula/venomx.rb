class Venomx < Formula
  desc "Terminal multiplexer for humans and agents"
  homepage "https://github.com/venom-org/venomx"
  url "https://github.com/venom-org/venomx/releases/download/v0.0.1-alpha.6/venomx-x86_64-linux.tar.gz"
  version "0.0.1-alpha.6"
  sha256 "1d1a54038d99551c4103353fad48da62f0a6fdab5b2f0555d3f0e6d0f4f30223"
  license "MIT"

  # Release builds exist for Linux x86_64 (the URL above) and macOS arm64 (below).
  # Every platform keeps a URL so the formula loads everywhere; `depends_on arch:`
  # then refuses Intel macOS and Linux arm64 before anything is downloaded.
  on_macos do
    on_arm do
      url "https://github.com/venom-org/venomx/releases/download/v0.0.1-alpha.6/venomx-aarch64-macos.tar.gz"
      sha256 "a306104ac77dd8210d950649c85bfc2a5f7b29f68a8c9e80b3264cc9e54ba477"
    end

    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64
  end

  def install
    bin.install "venomx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/venomx --version")
  end
end
