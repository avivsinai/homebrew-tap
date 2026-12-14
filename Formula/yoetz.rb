# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.119"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.119/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "cbd7b2e79c89d6c37f9070c499e02f16dc7673c72da6db593fe4d7ce00a4560c"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.119/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "bc83b4c4de38b750477d88abf2cbe4313a2d279384e07710c1cace1ebd1194c6"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.119/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9b2116e2874ace2257d399c18ef82cff924e4659bb04bcf9912b98016b6ba3a7"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.119/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "80e4111f26e3a45cd576a42f0df6ce30286ac5fdb408bef6601f05e208c0d8c6"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.119/yoetz-chatgpt-native-extension-0.5.119.zip"
    sha256 "0b4a6b9e660872c5779a820a1716113d6daa549583c52eb02d5b025f8d3c0700"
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
