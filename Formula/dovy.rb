# This file is written by scripts/render-formula.sh on each release of
# nassimus26/dovy; edit the script, not this file.
class Dovy < Formula
  desc "Compiler, build tool and language server for the Dovy language"
  homepage "https://dovy.cc"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/nassimus26/dovy/releases/download/v0.1.0/dovy-macos-arm64.tar.gz"
      sha256 "98cb190e1629f3e97a6134e99079962c41628d4d90092e58ac33257939a58ae8"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.1.0/dovy-macos-x64.tar.gz"
      sha256 "415b260da26e03493c73720ab4a8ddeef6d04c734d4d626ce6ff1876003678ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nassimus26/dovy/releases/download/v0.1.0/dovy-linux-arm64.tar.gz"
      sha256 "75a17f637c624bfb0537eeb99920e42389a1234b64e7a25d773bd1ccbc57bc29"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.1.0/dovy-linux-x64.tar.gz"
      sha256 "e3ccb7d7207f7325f644e713100af3ab0417800cc71e450472256823f02ac7ff"
    end
  end

  def install
    bin.install "dovy"
    prefix.install "LICENSE-MIT", "LICENSE-APACHE", "NOTICE"
  end

  def caveats
    <<~EOS
      dovy links native programs with the system C toolchain.
      On macOS that is Xcode's command line tools: xcode-select --install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dovy --version")

    system bin/"dovy", "new", "hello"
    cd "hello" do
      system bin/"dovy", "check"
      assert_match "Hello, Dovy", shell_output("#{bin}/dovy run")
    end

    (testpath/"sum.dovy").write <<~DOVY
      fun main() {
          let xs = [1, 2, 3, 4]
          print("sum: ${xs.fold(0) { acc, x -> acc + x }}")
      }
    DOVY
    assert_equal "sum: 10\n", shell_output("#{bin}/dovy run #{testpath}/sum.dovy")
  end
end
