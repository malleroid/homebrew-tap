class Audiotail < Formula
  desc "Stream the audio of selected macOS apps to stdout as PCM"
  homepage "https://github.com/malleroid/audiotail"
  url "https://github.com/malleroid/audiotail/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "54b84c887cb319e0a84a4d6471c53e5aba002648dac388045d8266cde1af0576"
  license "MIT"
  head "https://github.com/malleroid/audiotail.git", branch: "main"

  bottle do
    root_url "https://github.com/malleroid/homebrew-tap/releases/download/audiotail-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "6dcb7c56e67ab3e8f76d21a2419f77c53c1c8593fe104c3931185d896f206f9c"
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
