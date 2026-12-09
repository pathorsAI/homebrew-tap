# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.3.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.3.2/linerelay-darwin-arm64.gz"
      sha256 "c437a2ada58b06cf31081007a9a9de276b186782ad5fa67b3105fd56b3c113d8"
    else
      url "https://assets.pathors.com/linerelay/0.3.2/linerelay-darwin-x64.gz"
      sha256 "567ebde37191e45e1632c58e38f9f7c7da33493ae881f7d385ba1988b24234f9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.3.2/linerelay-linux-arm64.gz"
      sha256 "cd5c5828f4fcafe088af1f33585c3e0749312d2cfddd6276071bd398f441e249"
    else
      url "https://assets.pathors.com/linerelay/0.3.2/linerelay-linux-x64.gz"
      sha256 "c60e58df02522cb50fb929a880346d74707e2ec7b2a5c15526ab7b53b6d3119c"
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
