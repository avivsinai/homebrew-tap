# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.108"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.108/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "83920b9b7501038b51b8e3edc7380b109113b29cb0323eb5a86f7d4583585661"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.108/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "379b01fd904b78477d892917005fed7056d23b3a3a22b5f9fd2af1c28c0f32be"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.108/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8e3f24d9e5f274e7c79af577d4c85bb60f8b7308c62543e2fce9c0274a6121b8"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.108/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f482b78cb8e8c775eeb56bb176d4859c9408bc08c643a8bb9d2d7725f845a008"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.108/yoetz-chatgpt-native-extension-0.5.108.zip"
    sha256 "15557f507a62537e2added23c6648f37d8ce9a7640d2db0985db2a690060538b"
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
