# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.122"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.122/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "907f19ea9f5b9bc7443713aa71e67cae85db72a5c2b5964c22008db81e5d78b6"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.122/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "ff1539dd8c645d343b91db481ca33854deb51ca1f888fb829b890d51336e64ee"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.122/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "950091d8703bb561d92c8cc1d9f082af18b082d3827244dd772ddf6404cac03f"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.122/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5e41ca39c5aba5b92310282182719fa2ac83b4d397ba9fb5112c1c967cd1b551"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.122/yoetz-chatgpt-native-extension-0.5.122.zip"
    sha256 "78c851f1e2cf106a030ae9b0fa70c5879dcbeff8323d2a0af4fe01b52ddb7740"
  end

  def install
    bin.install "yoetz"
    (share/"yoetz").install "scripts", "recipes"
    resource("chatgpt_native_extension").stage do
      (share/"yoetz/extensions/chatgpt-native").install Dir["*"]
    end
  end

  test do
    system "#{bin}/yoetz", "--version"
  end
end
