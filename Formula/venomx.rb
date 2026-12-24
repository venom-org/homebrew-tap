class Venomx < Formula
  desc "Terminal multiplexer for humans and agents"
  homepage "https://github.com/venom-org/venomx"
  version "0.0.1-alpha.11"
  license "MIT"

  # One prebuilt release binary per platform. Each url line is followed by its
  # sha256 line: .github/scripts/update-formula relies on that pairing.
  on_macos do
    # The macOS binaries are built for macOS 15 (Sequoia) or later.
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/venom-org/venomx/releases/download/v0.0.1-alpha.11/venomx-aarch64-macos.tar.gz"
      sha256 "fc7a8b60330b91ea1d15228fde7d2b915fb703d536349158b452ddbb8d82ae32"
    end
    on_intel do
      url "https://github.com/venom-org/venomx/releases/download/v0.0.1-alpha.11/venomx-x86_64-macos.tar.gz"
      sha256 "806d251ad5cf0f77bcdabf344683c4422b44ffab6f2c52884ef107e4d244ce78"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/venom-org/venomx/releases/download/v0.0.1-alpha.11/venomx-aarch64-linux.tar.gz"
      sha256 "dfc2e71f03ab32671849f9c723ee55150144b80b91e627a3de5794082a69de9c"
    end
    on_intel do
      url "https://github.com/venom-org/venomx/releases/download/v0.0.1-alpha.11/venomx-x86_64-linux.tar.gz"
      sha256 "6697fc4dd9ddaba5f0ab50ee1ace4b63dd613f17592a541b43df72ac8e928d9d"
    end
  end

  def install
    bin.install "venomx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/venomx --version")
  end
end
