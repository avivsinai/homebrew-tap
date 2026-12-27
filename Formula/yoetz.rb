# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.132"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.132/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "ebf6455b8b722ca41968e01cb9c82f0c2ce998281420f261f63bcacabb041a0b"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.132/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "6d5c3ccffecaa4339a90061ff0bf1076f43df750ec5daeb7fc475b44fd5e3d61"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.132/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d27aba6ee51f9617cc7950f0da3db7ab3a5ca89466aaae7d4b5f3cbf08e13530"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.132/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d7646eb4c8c80ca2352d16991362705cc8f259859351a6be54aed18dee5c0972"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.132/yoetz-chatgpt-native-extension-0.5.132.zip"
    sha256 "5c3fc7561a84f77462cc87bf51f751ce7dab4adf710ee3ab0b71843ec2e7baa3"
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
