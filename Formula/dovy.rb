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
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.7/dovy-macos-arm64.tar.gz"
      sha256 "0772cc0dd8f573e4e4273bf3f3704e8ac839b34979e0e8c44ef25353a7d48797"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.7/dovy-macos-x64.tar.gz"
      sha256 "0ca925e0e543099e149315b46767ce2ebc6b8929bc7beeb1f8a4c9e6fc812f77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.7/dovy-linux-arm64.tar.gz"
      sha256 "9fbbc444b0b6162e53d29bd1f9831634c6defb2ce85c8c2c6ee510d71c4f10e7"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.7/dovy-linux-x64.tar.gz"
      sha256 "8296eabecb019381a001732c0444407e392ad5d38fe9a6d77854f2da82fd72dc"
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
