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
      url "https://github.com/nassimus26/dovy/releases/download/v0.4.0/dovy-macos-arm64.tar.gz"
      sha256 "675efab661dbf27a4a5c94d118a167ecb79a51353bb3e54d585076f5b68e1094"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.4.0/dovy-macos-x64.tar.gz"
      sha256 "f0a9d5966f8f6eb5dc861dc5e6aef1fcfe664a12bcbbf628edd81208657d80fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nassimus26/dovy/releases/download/v0.4.0/dovy-linux-arm64.tar.gz"
      sha256 "8134636690af010aac14cd0d3d3d4ffaf0e0ccc32872fb89bb6ed7324f8064ba"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.4.0/dovy-linux-x64.tar.gz"
      sha256 "7fc96146abd6026ac924f8f354634e3780c522becc65f2fc2a91c1388fa20f15"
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
