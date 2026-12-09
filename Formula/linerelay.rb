# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.3.7"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.3.7/linerelay-darwin-arm64.gz"
      sha256 "15d4a99b9eec180f9350c6d74410b69393cb55aa1886a795f20f59ecb280f975"
    else
      url "https://assets.pathors.com/linerelay/0.3.7/linerelay-darwin-x64.gz"
      sha256 "f8e1d7512bf5a62974ce0ecd5ef0e9bd9d0c2d0df0b72d769ae585df1c9f88ed"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.3.7/linerelay-linux-arm64.gz"
      sha256 "8926aaafcae56c59106efadda9fd2bdebd6ef1d8f49d96296df114d33dad7027"
    else
      url "https://assets.pathors.com/linerelay/0.3.7/linerelay-linux-x64.gz"
      sha256 "5c1597df1745fb0b21913d65c582ca8ba23e233eda7ac498aaad38339b86b517"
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
