class Riftpipe < Formula
  desc "Peer-to-peer, end-to-end encrypted file and folder sync CLI"
  homepage "https://github.com/earv1/riftpipe-cli"
  version "0.2.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/earv1/riftpipe-cli/releases/download/v0.2.1/riftpipe-aarch64-apple-darwin.tar.gz"
      sha256 "1f1692240a650d359802de2826c9af15f6e1646b725f761ddf77380a2c639a4e"
    end
    on_intel do
      url "https://github.com/earv1/riftpipe-cli/releases/download/v0.2.1/riftpipe-x86_64-apple-darwin.tar.gz"
      sha256 "272d9d6a96b2695f0d8005e9119a53fef1c89f01b4edf89e7b44d7cf01d80fd0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/earv1/riftpipe-cli/releases/download/v0.2.1/riftpipe-aarch64-unknown-linux-musl.tar.gz"
      sha256 "456bcbc8c8eaccfcebb41e8e59518c8e49426f4ce898ec086c39fdea9fc68ed5"
    end
    on_intel do
      url "https://github.com/earv1/riftpipe-cli/releases/download/v0.2.1/riftpipe-x86_64-unknown-linux-musl.tar.gz"
      sha256 "98cf98dd49a9b5f2b74183166b87732da5a54e9d857b2ac05882f52fa9209191"
    end
  end

  def install
    bin.install "riftpipe"
  end

  test do
    assert_match "riftpipe", shell_output("#{bin}/riftpipe --version")
    assert_match "converged: YES", shell_output("#{bin}/riftpipe text")
  end
end
