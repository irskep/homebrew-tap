class Autowt < Formula
  desc "Better git worktree experience"
  homepage "http://steveasleep.com/autowt/"
  version "0.6.2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/irskep/autowt/releases/download/v0.6.2/autowt-darwin-arm64"
      sha256 "eb5eaa1612f8f28eb60f8425e956eb6f83d52ea09d437313bc7a43e229c3a283"

      resource "awt" do
        url "https://github.com/irskep/autowt/releases/download/v0.6.2/awt-darwin-arm64"
        sha256 "0ea231bdd459407439c6dfd5fbc56acd4b5340e1846d4b52e31d1627d1cdbe34"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/irskep/autowt/releases/download/v0.6.2/autowt-linux-arm64"
      sha256 "7257cfe814bc7338893a5891b97d255020453439df29af7fe0ce5926eb5db04a"

      resource "awt" do
        url "https://github.com/irskep/autowt/releases/download/v0.6.2/awt-linux-arm64"
        sha256 "d7e90d30c51917509635077352ed3239131a6ff7d0e0cfb7b6c8583e630e211e"
      end
    end

    on_intel do
      url "https://github.com/irskep/autowt/releases/download/v0.6.2/autowt-linux-amd64"
      sha256 "b69f215bfe8fc57425310815260143773e2301ee1658a4f1cee49e419d7a1205"

      resource "awt" do
        url "https://github.com/irskep/autowt/releases/download/v0.6.2/awt-linux-amd64"
        sha256 "aa60a3522320d635202a340449431de9c2a7dc4484333cfc9dc0014fc3737c13"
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
