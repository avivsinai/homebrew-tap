# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.133"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.133/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "869bd6ba57be735672e22a2fd573dceede24b91da2d611368d50189db6b2dd5f"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.133/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "715d4192109a4417f131058eab45c14e1e768773d599eaa6d804f751d0f00244"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.133/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5c88ba5fabee4a98196cfdc8165def5f71d799a4b92749a042e44fb8a7879b44"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.133/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "16ad11bf680985e073d714e4f68de04234a2a3ad03e31e863d5aa0a0bcfc1835"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.133/yoetz-chatgpt-native-extension-0.5.133.zip"
    sha256 "8385f1cb939116ad80d00946a170c4d1e51b7a21d7808efa4d60e84600267a6d"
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
