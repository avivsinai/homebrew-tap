# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.128"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.128/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "6b498dcbf619db12e88ac37fbef2d8cdca8985564588aaa49e9a6857327f8c01"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.128/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "4fd2c8517d06e9ab9dc7ec7f4b040a47d3b36b1116244946b3c9db2de863d490"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.128/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fabbf48a4e049e2a614660bb8bcd72dc15de3cb4328339e822f5739e28b1950f"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.128/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e6c0f67561c0791d9e4bf5110c4658fcc0103668d05861487d4a7f33399906f3"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.128/yoetz-chatgpt-native-extension-0.5.128.zip"
    sha256 "1e18cb15b0a360d5bfe987d35367264073df70ced75ed9d75b56dc2d7b8ddd27"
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
