# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.118"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.118/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "e9142425305ddfbf84c319345929224c4c9ed865e3f5ea73ea11d122e3d20292"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.118/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "ca745ac0b460e80f9037dc236f8714f9c51404439baa120229f56d774053139b"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.118/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f1186d3b3049dfd7ab3ebbbcb98b181569809086ae33646d5c6cef076c1d41e"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.118/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ef853a4bcb4f2a94f7ff2c7f71311dbec941c8c8b5e0b56821be1d48482af091"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.118/yoetz-chatgpt-native-extension-0.5.118.zip"
    sha256 "df206f7760e034f55f6cfae6d09015948036a60525c46cbd724f8b0a20f31d08"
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
