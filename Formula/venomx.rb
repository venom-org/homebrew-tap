class Venomx < Formula
  desc "Terminal multiplexer for humans and agents"
  homepage "https://github.com/venom-org/venomx"
  version "0.0.1-alpha.12"
  license "MIT"

  # One prebuilt release binary per platform. Each url line is followed by its
  # sha256 line: .github/scripts/update-formula relies on that pairing.
  on_macos do
    # The macOS binaries are built for macOS 15 (Sequoia) or later.
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/venom-org/venomx/releases/download/v0.0.1-alpha.12/venomx-aarch64-macos.tar.gz"
      sha256 "b8ededbddaac27ff2ff3b040ccdda57ca7b08d73deea197d19729b2917778252"
    end
    on_intel do
      url "https://github.com/venom-org/venomx/releases/download/v0.0.1-alpha.12/venomx-x86_64-macos.tar.gz"
      sha256 "4881347c4f5af544f1ef8ed8b263312dbf71c75f55b7a1d06e140fd5364045a1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/venom-org/venomx/releases/download/v0.0.1-alpha.12/venomx-aarch64-linux.tar.gz"
      sha256 "1efd223481342ca85544965dd4c2e4aa6a796ff29f060a253885b26dada0ed04"
    end
    on_intel do
      url "https://github.com/venom-org/venomx/releases/download/v0.0.1-alpha.12/venomx-x86_64-linux.tar.gz"
      sha256 "494cf72552307c211c64f2131c5b0468bd69488292d864451d6ff31ef272ee57"
    end
  end

  def install
    bin.install "venomx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/venomx --version")
  end
end
