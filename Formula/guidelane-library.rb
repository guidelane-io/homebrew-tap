# This file is written by the Guidelane Library release. Changes made here are replaced.
class GuidelaneLibrary < Formula
  desc "Server that keeps one shared Guidelane Studio library on your own network"
  homepage "https://github.com/guidelane-io/guidelane-library"
  version "1.5.7"
  # The binary is proprietary, under the Guidelane Library license in EULA.txt.
  license :cannot_represent

  on_macos do
    url "https://downloads.guidelane.io/library/1.5.7/guidelane-library-1.5.7-universal-apple-darwin.tar.gz"
    sha256 "962148c288ad0ac0fd3ecd8657d40dcfe1db6924810b93e38bba05d3671f7315"
  end

  on_linux do
    on_intel do
      url "https://downloads.guidelane.io/library/1.5.7/guidelane-library-1.5.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f7a4f6e88779796e3b4d35a7152cef28ef5d1a3a93ea86ad25f652f43221b39e"
    end
    on_arm do
      url "https://downloads.guidelane.io/library/1.5.7/guidelane-library-1.5.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6652c90e65358f077ef2383bc11a2582fcc70c62ac3affb496b2a6296e75e86a"
    end
  end

  def install
    bin.install "guidelane-library"
  end

  service do
    run [opt_bin/"guidelane-library", "--config", var/"guidelane-library/library.toml", "run", "--init", "--data", "."]
    keep_alive true
    log_path var/"log/guidelane-library.log"
    error_log_path var/"log/guidelane-library.log"
  end

  def caveats
    <<~EOS
      To start Guidelane Library now and each time this computer starts, run:
        sudo brew services start guidelane-library

      The server keeps its data in #{var}/guidelane-library. Its log, with the
      address of the admin page and its setup code, is #{var}/log/guidelane-library.log.
    EOS
  end

  test do
    assert_match "Usage: guidelane-library", shell_output("#{bin}/guidelane-library help")
  end
end
