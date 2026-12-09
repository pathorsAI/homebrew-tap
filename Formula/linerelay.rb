# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.3.9"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.3.9/linerelay-darwin-arm64.gz"
      sha256 "f2be4715ff7aef4c4987996396d3b58044e8f29b9df5825d7d3522647fd86858"
    else
      url "https://assets.pathors.com/linerelay/0.3.9/linerelay-darwin-x64.gz"
      sha256 "a4c3c9a5b615a870d8bf5195c675a67b646490b56434791edb9fc57cffe65461"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.3.9/linerelay-linux-arm64.gz"
      sha256 "da2a1e521a6572ad0878af7bd409b557db7f97507bc910e5d61f50cebc083420"
    else
      url "https://assets.pathors.com/linerelay/0.3.9/linerelay-linux-x64.gz"
      sha256 "39ecf4ea3b62bcb32c0f46c41ed53be11ffba8d65412765c0cd330cc8b311591"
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
