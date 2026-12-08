# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.103"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.103/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "75103a89a095aea21224b6b0f50e1e5fda05b3bb7f5e5bd8d9c9b31794c11cae"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.103/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "c0b94194dc0086c29b5328338c47b14337f34469ceffde95068eaf370a14e66f"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.103/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "70edfa06686a42b0a7a5129a47e1a076eb38656e0a2cac597f6cbc5fac0e9792"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.103/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "85efeb0cdc3af842f6cfca53a8a7e5777d46ff0ec7f93e1209a2dbf10820cb4a"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.103/yoetz-chatgpt-native-extension-0.5.103.zip"
    sha256 "7e3b1c065fff2e751220c0248475ce84b22830138a4e211f1981e78fe43d42de"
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
