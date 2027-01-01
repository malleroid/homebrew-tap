class Audiotail < Formula
  desc "Stream the audio of selected macOS apps to stdout as PCM"
  homepage "https://github.com/malleroid/audiotail"
  url "https://github.com/malleroid/audiotail/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "aa7e312b90d389f3476a27d2f0cfc799d829e2f5168e6fe4192ecfc892fc183c"
  license "MIT"
  head "https://github.com/malleroid/audiotail.git", branch: "main"

  bottle do
    root_url "https://github.com/malleroid/homebrew-tap/releases/download/audiotail-0.2.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "951e704bd3fbd8e1251b36c1336173228ea9d5d26b0ec8137b9f9a521f927521"
  end

  depends_on "rust" => :build
  depends_on macos: :sonoma

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "PID\tINPUT\tOUTPUT\tBUNDLE_ID\tPATH", shell_output("#{bin}/audiotail --list")

    (testpath/"config.toml").write "rate = \"fast\"\n"
    output = shell_output("#{bin}/audiotail --app com.example.none --config #{testpath}/config.toml 2>&1", 1)
    assert_match "invalid config file", output
    assert_match "expected u32", output
  end
end
