class Tplc < Formula
  desc "TP-Link Kasa and Tapo smart-home devices from the terminal"
  homepage "https://github.com/piekstra/tplink-cloud-cli"
  license "GPL-3.0"
  version "0.4.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/piekstra/tplink-cloud-cli/releases/download/v0.4.1/tplc-aarch64-apple-darwin.tar.gz"
      sha256 "a86b24ff11d00431626a38ebbf3fdb571387097b6a3e0f28254f3752a93d411f"
    else
      url "https://github.com/piekstra/tplink-cloud-cli/releases/download/v0.4.1/tplc-x86_64-apple-darwin.tar.gz"
      sha256 "276783f57f244146f73b7b6e217fd1d9f36e4e4925992814590f45f6f9501bae"
    end
  end

  on_linux do
    url "https://github.com/piekstra/tplink-cloud-cli/releases/download/v0.4.1/tplc-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "b52511efb5216d8ea9b221381a77a7b3d844db319b6db624a2796a423b56a3f2"
  end

  def install
    bin.install "tplc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tplc --version")
  end
end
