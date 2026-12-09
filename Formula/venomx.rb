class Venomx < Formula
  desc "Terminal multiplexer for humans and agents"
  homepage "https://github.com/venom-org/venomx"
  url "https://github.com/venom-org/venomx/releases/download/v0.0.1-alpha.5/venomx-x86_64-linux.tar.gz"
  version "0.0.1-alpha.5"
  sha256 "26ee56316a153464a1e7964fb85200604f0893fb7b7a41e546a39b6a8cd69f5b"
  license "MIT"

  # Release builds exist for Linux x86_64 (the URL above) and macOS arm64 (below).
  # Every platform keeps a URL so the formula loads everywhere; `depends_on arch:`
  # then refuses Intel macOS and Linux arm64 before anything is downloaded.
  on_macos do
    on_arm do
      url "https://github.com/venom-org/venomx/releases/download/v0.0.1-alpha.5/venomx-aarch64-macos.tar.gz"
      sha256 "4d729383d65fe192d8a17785d327114e98b796d293f10254a8b22c39d95a5148"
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
