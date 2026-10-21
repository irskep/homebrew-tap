class Localci < Formula
  desc "Local post-commit validation runner"
  homepage "https://steveasleep.com/localci/"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/irskep/localci/releases/download/v0.3.0/localci_0.3.0_darwin_arm64.tar.gz"
      sha256 "991a252788f782a7b7c75f0c9740a3412d4bfca02c0402590ba58861df88b0f2"
    end

    on_intel do
      url "https://github.com/irskep/localci/releases/download/v0.3.0/localci_0.3.0_darwin_amd64.tar.gz"
      sha256 "4a29101e7bb50880ea6f64ccec5a19eda43aa391b0b0b7b829f4ac495ec79517"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/irskep/localci/releases/download/v0.3.0/localci_0.3.0_linux_arm64.tar.gz"
      sha256 "3e0a43e4811c7fa37cc76f93a5d7143a4edf504f655af64cbd69b37d4e816b0d"
    end

    on_intel do
      url "https://github.com/irskep/localci/releases/download/v0.3.0/localci_0.3.0_linux_amd64.tar.gz"
      sha256 "899ad5c600d8b4dd609057949e9389f4a117d9ab94c6cf785b9dd19dce3d989d"
    end
  end

  def install
    bin.install "localci"

    generate_completions_from_executable(bin/"localci", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/localci --version")
  end
end
