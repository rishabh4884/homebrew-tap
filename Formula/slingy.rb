class Slingy < Formula
  desc "Inspect project dependencies and verify local Python environments"
  homepage "https://github.com/rishabh4884/slingy"
  url "https://github.com/rishabh4884/slingy/archive/refs/tags/v0.1.0-alpha.2.tar.gz"
  version "0.1.0-alpha.2"
  sha256 "6056b92a46d370b143dcefefff02315a70f467d3ba4164b4fbb57a1e33eee134"
  license "MIT"

  depends_on "rust" => :build

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/slingy-cli")
  end

  test do
    assert_equal "slingy #{version}", shell_output("#{bin}/slingy --version").strip

    assert_match "slingy dashboard", shell_output("#{bin}/slingy --help")
    (testpath/"job.py").write "print(6 * 7)\n"
    definition = <<~SLINGY
      slingy 1
      project "tapcheck"
      runtime py { using "cpython" version "3" }
      task main { run @py "job.py" }
      check answer {
          for @main
          expect metric "stdout.number" { minimum 42 maximum 42 }
          timeout 10s
      }
    SLINGY

    (testpath/".slingy").write definition
    assert_equal definition, shell_output("#{bin}/slingy show --raw")
    assert_match "Static checks passed", shell_output("#{bin}/slingy validate")
    assert_match "stdout.number", shell_output("#{bin}/slingy show @answer")
    assert_equal definition, (testpath/".slingy").read
  end
end
