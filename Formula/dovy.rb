# This file is written by scripts/render-formula.sh on each release of
# nassimus26/dovy; edit the script, not this file.
class Dovy < Formula
  desc "Compiler, build tool and language server for the Dovy language"
  homepage "https://dovy.cc"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/nassimus26/dovy/releases/download/v0.2.0/dovy-macos-arm64.tar.gz"
      sha256 "bbd4b33563085c0d8a545ec6f44a39ab26958c65a3086cf4d5cbf7bd17977a16"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.2.0/dovy-macos-x64.tar.gz"
      sha256 "139518146df0fcceeac0148d2f9586a40f4b40200e6dc2f9722265c1e5bebcd2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nassimus26/dovy/releases/download/v0.2.0/dovy-linux-arm64.tar.gz"
      sha256 "db04201fa3e6e2e7f38c58093f5058f2cb4d48f86523f0c36b317127aff6dc33"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.2.0/dovy-linux-x64.tar.gz"
      sha256 "514e01051788e93a4d4ce87bb50c8851b3f24d5461976c6975b048a7042737c7"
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
