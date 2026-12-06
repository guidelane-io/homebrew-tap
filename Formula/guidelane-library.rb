# This file is written by the Guidelane Library release. Changes made here are replaced.
class GuidelaneLibrary < Formula
  desc "Server that keeps one shared Guidelane Studio library on your own network"
  homepage "https://github.com/guidelane-io/guidelane-library"
  version "1.5.5"
  # The binary is proprietary, under the Guidelane Library license in EULA.txt.
  license :cannot_represent

  on_macos do
    url "https://downloads.guidelane.io/library/1.5.5/guidelane-library-1.5.5-universal-apple-darwin.tar.gz"
    sha256 "d13bbf776d56eaea612936633ab90ace808e903f0ac063f779203ef19ece1b99"
  end

  on_linux do
    on_intel do
      url "https://downloads.guidelane.io/library/1.5.5/guidelane-library-1.5.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "08891d2b24dd9852a010631c3df27d8a4c69d3b8b00e42b426074f926dae761c"
    end
    on_arm do
      url "https://downloads.guidelane.io/library/1.5.5/guidelane-library-1.5.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "251665d5fe71f8f93931ddbf7da87a3dad442b4a63e193bb819352ad275d53ce"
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
