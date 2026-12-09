# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.2.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.2.3/linerelay-darwin-arm64.gz"
      sha256 "6e8d1d52db615345c56fd044bbccff229f8d1e845aa6afe0b3480c8fedb978c5"
    else
      url "https://assets.pathors.com/linerelay/0.2.3/linerelay-darwin-x64.gz"
      sha256 "cc0e7a2d9d3abcbeaee0c44529e3d79381bea3be902314d6e64c6f7b652fc9ad"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.2.3/linerelay-linux-arm64.gz"
      sha256 "bd5529214b20a980e8fbd9887c2d1ed59a3adff0c64c0ae0c8460305d07cd458"
    else
      url "https://assets.pathors.com/linerelay/0.2.3/linerelay-linux-x64.gz"
      sha256 "fa7022a6e2ec53012c4572a8e72b6433b6edb68d58578b63eebfd76399cc7a6e"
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
