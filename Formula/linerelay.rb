# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.10.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.10.0/linerelay-darwin-arm64.gz"
      sha256 "2ad04c5dd90d4fdbd4d94ebed0be55090887744d7e39cf0a6dacc5ea44fd89c6"
    else
      url "https://assets.pathors.com/linerelay/0.10.0/linerelay-darwin-x64.gz"
      sha256 "3fb657e61da3db1013ad86b21003d0f0eeb165209c7d808a60d321cf97e45133"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.10.0/linerelay-linux-arm64.gz"
      sha256 "a5643e2b3f6422f6634f530e953530570b6f83b8e6b73498a4e40ac9f640c2b6"
    else
      url "https://assets.pathors.com/linerelay/0.10.0/linerelay-linux-x64.gz"
      sha256 "84082085d9ca115b83a07694129b62ed6d9e9029eec0ee30f92ac9a82e9e4a4b"
    end
  end

  def install
    # Homebrew gunzips the single-file download to linerelay-<os>-<arch>.
    binary = Dir["linerelay*"].first
    chmod 0755, binary
    bin.install binary => "linerelay"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/linerelay version")
  end

  service do
    run [opt_bin/"linerelay", "serve"]
    environment_variables LINERELAY_AUTO_UPDATE: "0"
    keep_alive true
    working_dir var
  end

  def caveats
    <<~EOS
      This formula is one way to run LineRelay. Do not also install the curl
      package or a systemd unit: two nodes on one LINE login get that login
      kicked off. LINERELAY_AUTO_UPDATE is off so Homebrew owns upgrades.
    EOS
  end
end
