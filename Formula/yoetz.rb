# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.124"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.124/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "6cf94d9eb7c40451cf78d05e73e3b22702b0f19132b5abb405e8a261597bcc7b"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.124/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "826d41c2f00f79a358f4c00d78ad89644d728ac1c8fa1d2c81f215be20502b87"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.124/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ab547b43f3b8dfbe9cb4e8d27fb15af71da7f2e6ac83048a6ebc089a75255e43"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.124/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "48cc39c216d5a7b0b34d6dd3377e5e21c32d995aeb67f2b14cfa89924d7f5ff8"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.124/yoetz-chatgpt-native-extension-0.5.124.zip"
    sha256 "508e65cba1932bb75c36db592e8a4b4c20e782445d3630eeb9fe674c543dd7cb"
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
