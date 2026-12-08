# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.102"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.102/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "34dc33ce70d3abde4b3f2da64d0e0f782bff3a7dd412fad864b63b569757dbeb"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.102/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "0bf7c78e166c5a92f132ea756bd7f88e384c4502d5d02e3b78e1b1772f72f3af"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.102/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0eb83cddd66f5ae935a4e1baddf16d1ff4fb24187d7ca276524d02a1741b46be"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.102/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "48f3eebbd0b763294ad6e13e716d73834fb720135dfb17b4b4ee060f4af777fd"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.102/yoetz-chatgpt-native-extension-0.5.102.zip"
    sha256 "5e435b68369ae9e74d222c744d76e38c05198ce11057a645c59fd4c2d107d744"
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
