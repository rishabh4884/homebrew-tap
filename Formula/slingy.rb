class Slingy < Formula
  desc "Inspect project dependencies and verify local Python environments"
  homepage "https://github.com/rishabh4884/slingy"
  url "https://github.com/rishabh4884/slingy/archive/refs/tags/v0.1.0-alpha.1.tar.gz"
  version "0.1.0-alpha.1"
  sha256 "f62dc9aef8ff673db8588a89e4b4438b61d9eda563025daa8332f07276cbd535"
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

    definition = "slingy 1 project \"tapcheck\"\n"
    (testpath/".slingy").write definition
    assert_equal definition, shell_output("#{bin}/slingy show --raw")
    assert_match "Static checks passed", shell_output("#{bin}/slingy validate")
    assert_equal definition, (testpath/".slingy").read
  end
end
