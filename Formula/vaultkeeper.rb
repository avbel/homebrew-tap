class Vaultkeeper < Formula
  desc "Bitwarden-compatible password manager for the desktop"
  homepage "https://github.com/avbel/vaultkeeper"
  version "0.2.1"
  license "GPL-3.0-only"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/avbel/vaultkeeper/releases/download/v#{version}/vaultkeeper-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ca872fd2176b44a1c0ce2ef1d0acefc05dba0ca017e4a955c8c07c28c5191ad2"
    end
    on_arm do
      url "https://github.com/avbel/vaultkeeper/releases/download/v#{version}/vaultkeeper-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4ce7c1ad720b05cb5ce01569668ceda16e59334fd625d8f4e905a0e9e521ab7c"
    end
  end

  def install
    bin.install "bin/vaultkeeper"
    (share/"vaultkeeper").install Dir["share/vaultkeeper/*"]
  end

  def caveats
    <<~EOS
      Vaultkeeper writes its launcher entry on first start; run `vaultkeeper` once.
      It links the desktop's own libraries; install them if they are missing:
        Ubuntu: sudo apt install libxkbcommon0 libwayland-client0 libegl1 libfontconfig1 libudev1
        Fedora: sudo dnf install libxkbcommon libwayland-client mesa-libEGL fontconfig systemd-libs
      "Start at login" is in Vaultkeeper's Settings; there is no `brew services` entry.
      Updates come from `brew upgrade vaultkeeper`.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vaultkeeper --version")
  end
end
