class Mog < Formula
  desc "Markdown pager with picture headings and diagrams; review AI agents' docs in Rex"
  homepage "https://github.com/dmotylev/mog"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.11.0/mog-v0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "7a7dbdbca6e3a4474ad2510a93a12f9fb4f28c6894c2a9a7958f194b69c0109c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.11.0/mog-v0.11.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3ce2c6f33fde90adc89337a3bfcd93ea500e7718e6125e0b0a85c82ccf88746c"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.11.0/mog-v0.11.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "52bc425559520b7860db289b6b8fdf3c0a65856e7e1dcdb12b408482a0a7a668"
    end
  end

  def install
    bin.install "mog"
    # Its release signature, which mog checks before restarting
    # as a new version on its own.
    pkgshare.install "mog.minisig2"
  end

  test do
    (testpath/"t.md").write "# Hello\n\nfrom mog\n"
    assert_match "from mog", shell_output("#{bin}/mog --dump 40 t.md")
  end
end
