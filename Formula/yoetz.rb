# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.120"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.120/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "295dbaa597462afe126b0c300bcf8379836beb6a3821252c5e64642908ef4404"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.120/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "9d49f269cfffd7de904574f4dfbd431cb01ba5039655ea0022d7c5f95b7f8310"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.120/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9257290e9f96457a8d70aeeff07d4d2ec9cecb0ff5c65a190e3d61659e991cda"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.120/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "04a1813e2dbda0d0801dcbac4f3ded8991f7f5950d6feabf79dd20fbc178b119"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.120/yoetz-chatgpt-native-extension-0.5.120.zip"
    sha256 "2db2229b838d6109618da1584145d08ef47b79a4e6d959a57c094bc0a18e263a"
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
