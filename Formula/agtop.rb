class Agtop < Formula
  desc "Run and monitor AI coding agents on one screen"
  homepage "https://github.com/a4ivi401/agtop"
  url "https://github.com/a4ivi401/agtop/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "3675d8c76b6cdbb9b7298647f7fd29d49355947b3150cb18f0ec826463ae334e"
  license "MIT"
  head "https://github.com/a4ivi401/agtop.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  def caveats
    <<~EOS
      After an upgrade, restart the background process to use the new version.
      This stops all running agents:
        agtop stop
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agtop --version")
  end
end
