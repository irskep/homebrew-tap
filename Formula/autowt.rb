class Autowt < Formula
  desc "Better git worktree experience"
  homepage "http://steveasleep.com/autowt/"
  version "0.6.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/irskep/autowt/releases/download/v0.6.1/autowt-darwin-arm64"
      sha256 "28527dd0596298ecaed14247aae667889e1e82839b89cdf5ce6517994650d442"

      resource "awt" do
        url "https://github.com/irskep/autowt/releases/download/v0.6.1/awt-darwin-arm64"
        sha256 "6952a6b92ff522459e9430e1e0dffc65867dc76394c6878d7b147b4431525413"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/irskep/autowt/releases/download/v0.6.1/autowt-linux-arm64"
      sha256 "04c91dce6f964afcab236dcbfb7d0fb1bf102eb81cc170b842fb57604c4eeb51"

      resource "awt" do
        url "https://github.com/irskep/autowt/releases/download/v0.6.1/awt-linux-arm64"
        sha256 "65eb98d90734a577d343f7d2212f04b7bb5067e210de11358e4f3615bbf1ea46"
      end
    end

    on_intel do
      url "https://github.com/irskep/autowt/releases/download/v0.6.1/autowt-linux-amd64"
      sha256 "1e4d4c50c928c39cff68d2e36560b9538050992037f160ec58173531a61c8578"

      resource "awt" do
        url "https://github.com/irskep/autowt/releases/download/v0.6.1/awt-linux-amd64"
        sha256 "5b987d367d58d11f84061983d3b36a22c6d9d345fd5c653e8f0070b8f777d938"
      end
    end
  end

  def install
    binary = Dir["autowt-*"].first
    chmod 0755, binary
    bin.install binary => "autowt"

    resource("awt").stage do
      awt_binary = Pathname.pwd.children.first
      chmod 0755, awt_binary
      bin.install awt_binary => "awt"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/autowt --version")
    assert_match version.to_s, shell_output("#{bin}/awt --version")
  end
end
