# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.3.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.3.0/linerelay-darwin-arm64.gz"
      sha256 "e48139a67264ca9f6c56b8109687ab43784e03b453de996c742edabc0e0509bf"
    else
      url "https://assets.pathors.com/linerelay/0.3.0/linerelay-darwin-x64.gz"
      sha256 "c6f0fa999d754f8eece05a6a7ee073fe1922178dea707810aa2d6c2dfe9b7ae6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.3.0/linerelay-linux-arm64.gz"
      sha256 "e049ce0ef3d9476ec31a794da2f14bea57d696400d7a3700dd05ee76705a87d2"
    else
      url "https://assets.pathors.com/linerelay/0.3.0/linerelay-linux-x64.gz"
      sha256 "392cd06edef408950da1fdcff4aeff15f8dd605f2cfd921ef2f9dd4632093a96"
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
