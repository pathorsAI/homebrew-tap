# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.5.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.5.3/linerelay-darwin-arm64.gz"
      sha256 "930519be840a3ee4f0c86513e1e147e34fd1659f1eb6986cf239045c064ff942"
    else
      url "https://assets.pathors.com/linerelay/0.5.3/linerelay-darwin-x64.gz"
      sha256 "859339e17b55a061aa4cd8d28501a0eb8d1f2194b7da4a00f0172f195f34daf8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.5.3/linerelay-linux-arm64.gz"
      sha256 "86044179a20b82c177804ad36630898595b8fb9f740c63551ee2b30202b34a64"
    else
      url "https://assets.pathors.com/linerelay/0.5.3/linerelay-linux-x64.gz"
      sha256 "7507ddd23c3a1aa19f53c36087829962a1bb7bd4d9ea7b3f57e544f5936040f5"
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
