# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.111"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.111/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "49edcc4166e6f532b179bf61a68c1a34e98f03cf15eb47d49a66d9ac91ba7d86"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.111/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "c8cfce7bf4cb36f6d8526aee4557015e61c601dabd7bc5f3b08924da8a386274"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.111/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "73912c7e8636158ecdd8c59254f411e9fbfc4d1d3abfabbf5ac52a64f20d54cc"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.111/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "75f66df7f6ee56dd0df6d2f600d98021a917b0920efe073ae9b077cd3d962c2a"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.111/yoetz-chatgpt-native-extension-0.5.111.zip"
    sha256 "20e583a7fb0498751e26a904e1f5dab55b4e1aeee351daee89d273d5528f3cfa"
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
