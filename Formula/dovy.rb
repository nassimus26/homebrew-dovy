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
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.6/dovy-macos-arm64.tar.gz"
      sha256 "d0db233b1837fc26894e0e1ef6bf847a026b4e695fd1daf591ab3c313272823b"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.6/dovy-macos-x64.tar.gz"
      sha256 "a3b0cbe256213602eb71aa7834c4e47a09a2b99e9588b20544e5846cff730fd1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.6/dovy-linux-arm64.tar.gz"
      sha256 "22abc49feffabc64e135cdac9e05d79adf1830255cc4ae0e6e4e2b57e2c3570d"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.6/dovy-linux-x64.tar.gz"
      sha256 "647adc41865e39caf2dd91def280240ad946d519fd525019a17c870d501d360c"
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
