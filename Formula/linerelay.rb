# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.15.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.15.0/linerelay-darwin-arm64.gz"
      sha256 "b387630f294f4829bee1e266c7cf70e8e6ae43e6810002b43b2d3b67a23af855"
    else
      url "https://assets.pathors.com/linerelay/0.15.0/linerelay-darwin-x64.gz"
      sha256 "12e3d19c80920780e900d18d6f4f3166c06481ca35c48455b7474b37456b3837"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.15.0/linerelay-linux-arm64.gz"
      sha256 "e2e020aabce11a42b03eb3234c23abfd2e2ded71ba2686193b6f22f41fa09c31"
    else
      url "https://assets.pathors.com/linerelay/0.15.0/linerelay-linux-x64.gz"
      sha256 "5bfdd20e511b327d2490f6781e7b2613e133c28f64df23ae2ea81e961abe039d"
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
