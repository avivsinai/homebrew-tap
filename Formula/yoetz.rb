# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.117"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.117/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "be665ee1d035997a5fc1feac661ff69df8fc9efd617a15e2c2e23a60b9904742"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.117/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "13253b1277b3c6c4b3f5d0b9d657ee57ed3bf777c24127c4f79c9e2798360c0f"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.117/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "51c98687d35cbd2b665c2cfbdacb4da1a86d2873ecb77d39568799311b3e0303"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.117/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f08a0f0e2b87cd6377822042304a47613079658387c405a4218ee6f3758dd74f"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.117/yoetz-chatgpt-native-extension-0.5.117.zip"
    sha256 "5d82856f27b07744ab9d67af8b7b0b4c8e37df7dd0de718a6a6a28053f412187"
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
