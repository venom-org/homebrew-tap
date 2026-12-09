class Venomx < Formula
  desc "Terminal multiplexer for humans and agents"
  homepage "https://github.com/venom-org/venomx"
  version "0.0.1-alpha.6"
  license "MIT"

  # One prebuilt release binary per platform. Each url line is followed by its
  # sha256 line: .github/scripts/update-formula relies on that pairing.
  on_macos do
    # The macOS binaries are built for macOS 15 (Sequoia) or later.
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/venom-org/venomx/releases/download/v0.0.1-alpha.6/venomx-aarch64-macos.tar.gz"
      sha256 "a306104ac77dd8210d950649c85bfc2a5f7b29f68a8c9e80b3264cc9e54ba477"
    end
    on_intel do
      url "https://github.com/venom-org/venomx/releases/download/v0.0.1-alpha.6/venomx-x86_64-macos.tar.gz"
      sha256 "bd772f711cefbda5c756d5b7f1b590c784d92fbd6faf2626dc1eaeb97d893332"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/venom-org/venomx/releases/download/v0.0.1-alpha.6/venomx-aarch64-linux.tar.gz"
      sha256 "c258d1173e17c31a43c4faf62f7487c6b14f3885909c184f1f85d74868286c4c"
    end
    on_intel do
      url "https://github.com/venom-org/venomx/releases/download/v0.0.1-alpha.6/venomx-x86_64-linux.tar.gz"
      sha256 "1d1a54038d99551c4103353fad48da62f0a6fdab5b2f0555d3f0e6d0f4f30223"
    end
  end

  def install
    bin.install "venomx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/venomx --version")
  end
end
