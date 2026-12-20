# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.126"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.126/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "1338250c30ea13e8d7c329033b9ef7c36cb5c261b6dd987dd3770f03430a623e"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.126/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "b770d167cf3b572552dc7c73ae11bb07d2c300da59bd80770d8fd0c940ccb425"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.126/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d1d8fadbc0db95d6a805ac22912859213296d89fa49884aa01c8221ca2735f06"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.126/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "abd2942cebeb8508f41fdcab5605860f625eff744ac5fbe99832a44a951d2c1c"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.126/yoetz-chatgpt-native-extension-0.5.126.zip"
    sha256 "e2cb95a5bf5f80690ee7eb6a1aea443f6d563124876af90cb87234a64c642e8d"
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
