class Hyperion < Formula
  desc "Single-binary zero-trust Ghost Credentials proxy and Freeze-and-Escalate fabric for AI agents"
  homepage "https://github.com/aetosdios27/hyperion"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aetosdios27/hyperion/releases/download/v0.2.0/hyperion-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "6fdb64033c7cbe84015c17c34f57d32b1fdb35f5ec88f3e9adbb177f591d10b9"
    else
      url "https://github.com/aetosdios27/hyperion/releases/download/v0.2.0/hyperion-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "361640aebc0350ab48277be47e5aa0e5d1f97c9931e821225769142d8364894c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aetosdios27/hyperion/releases/download/v0.2.0/hyperion-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b9bd04ac925d3ef54ed23410311267e45f5e4798bd4e87a12358cdf85f6934ba"
    else
      url "https://github.com/aetosdios27/hyperion/releases/download/v0.2.0/hyperion-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b7ffe0ec4dca493d601d194efb979be9b98f392a3ab5cc3d11565baa5fcbcb07"
    end
  end

  def install
    bin.install "hyperion"
    bin.install_symlink "hyperion" => "hyp"
  end

  test do
    assert_match "hyperion", shell_output("#{bin}/hyperion --version")
    assert_match "hyperion", shell_output("#{bin}/hyp --version")
  end
end
