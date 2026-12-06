class Mog < Formula
  desc "Markdown pager that draws headings and Mermaid diagrams as pictures"
  homepage "https://github.com/dmotylev/mog"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.2.0/mog-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "69eae2a691ec552fec886057f93f77d26b72e0f6a56737c7b2cb2331f3e3d88e"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.2.0/mog-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "0e94bcc1ea23e3af90ccc535b1f51f228868acc7f87cb28754b5793272b7b3ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.2.0/mog-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b5de6c98aad0a8e08f90807ae045efc776b6196c36b72e1602208caac4df79d3"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.2.0/mog-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0f3e3d6dcae8a93b492d0c156d3a0a761f993868ddd3f15fcd3e8acee6c50123"
    end
  end

  def install
    bin.install "mog"
  end

  test do
    (testpath/"t.md").write "# Hello\n\nfrom mog\n"
    assert_match "from mog", shell_output("#{bin}/mog --dump 40 t.md")
  end
end
