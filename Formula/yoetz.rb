# typed: false
# frozen_string_literal: true

class Yoetz < Formula
  desc "Fast CLI-first LLM council, bundler, and multimodal gateway for coding agents"
  homepage "https://github.com/avivsinai/yoetz"
  version "0.5.114"
  license "MIT"
  depends_on "node"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.114/yoetz-x86_64-apple-darwin.tar.gz"
      sha256 "69ccc9f5da889cc32877d5320bdfd11e2e6bd619ff8181ce08ddbc32c0538cd6"
    end
    if Hardware::CPU.arm?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.114/yoetz-aarch64-apple-darwin.tar.gz"
      sha256 "d0d7ce12d664a1b7f5e192cecdf1f3aa6d83c053535fac1544e0cef54662f5cb"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.114/yoetz-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d5a97b93e9282248256f3881302ae8f6878dda8acde4cdf6f3f08f0f4e855296"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/avivsinai/yoetz/releases/download/v0.5.114/yoetz-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "47620f1936c6f910518f21b027935aa98b1c06345aa54d48b2d3741f08150d02"
    end
  end

  resource "chatgpt_native_extension" do
    url "https://github.com/avivsinai/yoetz/releases/download/v0.5.114/yoetz-chatgpt-native-extension-0.5.114.zip"
    sha256 "2ebacc69956fedbecbd7d31de667bb687fa10bfff3990a2470090ce87458fcad"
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
