# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.104"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.104/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "24f8a29f22728a91f4e70abc0db07397b4fe1523c77540a4239381adb29c1fde"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.104/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "18f82bb93ac16b8e1f807b1df0c57c3b5eda307050dfa9832254b854e2d739a6"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.104/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4ca1af2994a44b5153e87b73629122fe76f6bd1fed1aa32f3abedfaf8ad70b96"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.104/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "707d0459e61e6517f347138163461b05df192d898e55fa4cc004c6a4a7729ddc"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.104/yoetz-chatgpt-native-extension-0.5.104.zip"
    sha256 "88a9718837dc03b98975b6e5ad3a4f42d74b89cd4d33b85b82ed54ff21c1f767"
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
