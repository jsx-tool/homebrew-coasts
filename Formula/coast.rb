class Coast < Formula
  desc "Containerized Host — isolated dev environments on a single machine"
  homepage "https://github.com/jsx-tool/coasts"
  version "0.1.0-rc.1"
  license "MIT"

  depends_on "socat"

  on_macos do
    on_arm do
      url "https://github.com/jsx-tool/coasts/releases/download/v0.1.0-rc.1/coast-v0.1.0-rc.1-darwin-arm64.tar.gz"
      sha256 "65a56fb431b4425f4b56e9aad81e3b34f1379e3e7b56de2e7047d33a5985ed41"
    end
    on_intel do
      url "https://github.com/jsx-tool/coasts/releases/download/v0.1.0-rc.1/coast-v0.1.0-rc.1-darwin-amd64.tar.gz"
      sha256 "bf435b554cb83caf393355fb2f7f1245235d7fc5f5e3488eb4669b838ed3aa71"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jsx-tool/coasts/releases/download/v0.1.0-rc.1/coast-v0.1.0-rc.1-linux-arm64.tar.gz"
      sha256 "b7164dc1cd81eb43cea4c2f535df174e2bf099840c7fe5496a355ac44395438f"
    end
    on_intel do
      url "https://github.com/jsx-tool/coasts/releases/download/v0.1.0-rc.1/coast-v0.1.0-rc.1-linux-amd64.tar.gz"
      sha256 "985b387f79482be3f50d685772031017b5b38f6899680f31479cd7057c30e410"
    end
  end

  def install
    bin.install "coast"
    bin.install "coastd"
  end

  service do
    run [opt_bin/"coastd", "--foreground"]
    keep_alive true
    log_path var/"log/coastd.log"
    error_log_path var/"log/coastd.error.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coast --version")
  end
end
