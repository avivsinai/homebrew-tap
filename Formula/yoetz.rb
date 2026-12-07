# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.101"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.101/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "6a935ba627e5e6efab0a1a88007349d8b55593c83bc727e184fb4387c28a021d"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.101/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "f7ffc687a3f9a071df1bf74864698cd3e09ad583c180cb71742f2c3b8a57c1d9"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.101/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "62395db7f70ec8807ca0c758d1c10086e01e51f8417d28e90c3af9b4e174095d"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.101/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3675a564e0e25d85853dfaec4d8a8579412b7b63c25782b8eb73a1d88123cbb2"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.101/yoetz-chatgpt-native-extension-0.5.101.zip"
    sha256 "48248c13110a30d43ec249642fcaa45b20afb917897b0d09e00f953398e0c071"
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
