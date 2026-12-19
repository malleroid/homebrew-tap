class Audiotail < Formula
  desc "Stream the audio of selected macOS apps to stdout as PCM"
  homepage "https://github.com/malleroid/audiotail"
  url "https://github.com/malleroid/audiotail/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "54b84c887cb319e0a84a4d6471c53e5aba002648dac388045d8266cde1af0576"
  license "MIT"
  head "https://github.com/malleroid/audiotail.git", branch: "main"

  bottle do
    root_url "https://github.com/malleroid/homebrew-tap/releases/download/audiotail-0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "7e283a47a4cc879c2cd543302edb2adf5d837fad679e98e5eea4058904e0bcbd"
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
