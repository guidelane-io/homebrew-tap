# This file is written by the Guidelane Library release. Changes made here are replaced.
class GuidelaneLibrary < Formula
  desc "Server that keeps one shared Guidelane Studio library on your own network"
  homepage "https://github.com/guidelane-io/guidelane-library"
  version "1.7.0"
  # The binary is proprietary, under the Guidelane Library license in EULA.txt.
  license :cannot_represent

  on_macos do
    url "https://downloads.guidelane.io/library/1.7.0/guidelane-library-1.7.0-universal-apple-darwin.tar.gz"
    sha256 "c806e9b96779213eb1605c9f6f1396909203a135c8a774bd17cbb1df07645cc9"
  end

  on_linux do
    on_intel do
      url "https://downloads.guidelane.io/library/1.7.0/guidelane-library-1.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7611ba3a78abe1da118ccd07c76246a1ffe84d46e082c39361037ca9e711862c"
    end
    on_arm do
      url "https://downloads.guidelane.io/library/1.7.0/guidelane-library-1.7.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a5271d53d48d3a099df87155768b1dc67de43781d086f46f634bb6741e33f8e5"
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
