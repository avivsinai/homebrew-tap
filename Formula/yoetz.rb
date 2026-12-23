# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.127"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.127/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "f5c376b69dd1efb047e21e86add8b04585252cf0f67b2bac5ed79d3777d88d8f"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.127/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "0ef62dabcc4a04ef005af329a39a15d54162aff50efbe2ec226d330f6b7b88bd"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.127/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4f78340f4350435037e7026da9fb66f9dd7e393113f1b9e6abd11366ec9247f2"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.127/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "02bd92f34516a598798bfc024c223e2a1dcb66645ad692cfb227266e34cfe5f2"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.127/yoetz-chatgpt-native-extension-0.5.127.zip"
    sha256 "5aca57d633fd0c5f5b0c5cd71a2851a195099e9d11bddcd90ce622b422a5aa60"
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
