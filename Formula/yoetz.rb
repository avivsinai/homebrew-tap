# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.110"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.110/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "7027b26e1dab46d36c5642cce55410f096666a89e37f8404e524fb9c35d383d7"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.110/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "44d3cf9128db7129c43b2897d62fc01b86d99981e300afb6b86f5a9b3ae46b58"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.110/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "25849f5f5ac4bcb2f9abcd574f9cdf2d77f041615d1583f829976fa86e1e2bd5"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.110/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b2a993b2af890c19e22439f0c166576008d11df4d6c5f3423fa7b55d0e173223"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.110/yoetz-chatgpt-native-extension-0.5.110.zip"
    sha256 "b6da226e60d71517281a14d213f7f1be8ed61dc5d3e6146f59d416a48cda3b0e"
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
