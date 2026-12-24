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
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.0/dovy-macos-arm64.tar.gz"
      sha256 "cadda6e2f05938a4ee9d1b192c5d6529f26e55e6435ad69d61425d15b4f7c9f7"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.0/dovy-macos-x64.tar.gz"
      sha256 "d843720e54d20fa0668dcd60f1ed4411317e26b6013635763b28b70ac5893f42"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.0/dovy-linux-arm64.tar.gz"
      sha256 "554723aad826be4f91aed38491328b6afe653db8b53a927468833657a212a620"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.0/dovy-linux-x64.tar.gz"
      sha256 "f8358365f425a1043a8b0c45a93181f833e041f84d577c1fa28f854d95e093f8"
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
