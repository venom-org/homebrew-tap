class Venomx < Formula
  desc "Terminal multiplexer for humans and agents"
  homepage "https://github.com/venom-org/venomx"
  version "0.0.1-alpha.8"
  license "MIT"

  # One prebuilt release binary per platform. Each url line is followed by its
  # sha256 line: .github/scripts/update-formula relies on that pairing.
  on_macos do
    # The macOS binaries are built for macOS 15 (Sequoia) or later.
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/venom-org/venomx/releases/download/v0.0.1-alpha.8/venomx-aarch64-macos.tar.gz"
      sha256 "00934f5c9fffcaa9de481707cdb11b473cdbea44f9efa2b2d7a7882eebf53536"
    end
    on_intel do
      url "https://github.com/venom-org/venomx/releases/download/v0.0.1-alpha.8/venomx-x86_64-macos.tar.gz"
      sha256 "bb96006e05d8f8b2bf901d6b0f1cd605f858ff27a865665bca8da692ccb6c7cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/venom-org/venomx/releases/download/v0.0.1-alpha.8/venomx-aarch64-linux.tar.gz"
      sha256 "a9bb636b460ae00f150bc0840d2d5d74bb51903ab1031e3e4b0928da2e09df9e"
    end
    on_intel do
      url "https://github.com/venom-org/venomx/releases/download/v0.0.1-alpha.8/venomx-x86_64-linux.tar.gz"
      sha256 "855a4e5443418d555d2771e594cd25a8f601e76cb08048e45238faa879ddfc9b"
    end
  end

  def install
    bin.install "venomx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/venomx --version")
  end
end
