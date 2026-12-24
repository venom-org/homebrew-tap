class Venomx < Formula
  desc "Terminal multiplexer for humans and agents"
  homepage "https://github.com/venom-org/venomx"
  version "0.0.1-alpha.10"
  license "MIT"

  # One prebuilt release binary per platform. Each url line is followed by its
  # sha256 line: .github/scripts/update-formula relies on that pairing.
  on_macos do
    # The macOS binaries are built for macOS 15 (Sequoia) or later.
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/venom-org/venomx/releases/download/v0.0.1-alpha.10/venomx-aarch64-macos.tar.gz"
      sha256 "e10ed931909426b19241347381c39ca598a28abe03555d2ae2b205c728b2dac8"
    end
    on_intel do
      url "https://github.com/venom-org/venomx/releases/download/v0.0.1-alpha.10/venomx-x86_64-macos.tar.gz"
      sha256 "8dc9571bb63b02f27133b22b7aa586546da991d765e6e575e9a0c4bd0e3f9dda"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/venom-org/venomx/releases/download/v0.0.1-alpha.10/venomx-aarch64-linux.tar.gz"
      sha256 "a726465e4481c46088c21ff784e0d38e302cd825ea02654d65d62901de18626f"
    end
    on_intel do
      url "https://github.com/venom-org/venomx/releases/download/v0.0.1-alpha.10/venomx-x86_64-linux.tar.gz"
      sha256 "9c2fa3d5757477a6216736f663c936a6cd66d8be763635053fd4935c2b227e24"
    end
  end

  def install
    bin.install "venomx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/venomx --version")
  end
end
