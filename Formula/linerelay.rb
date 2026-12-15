# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.11.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.11.1/linerelay-darwin-arm64.gz"
      sha256 "b8be518ca7a3ab15d042ccf0809ac6d3cc940cdb4f369a8103b52ee1280ee377"
    else
      url "https://assets.pathors.com/linerelay/0.11.1/linerelay-darwin-x64.gz"
      sha256 "f20a55ccf56543798b7748a0da5e643366fccc3306bde42211052e3b3d775f6e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.11.1/linerelay-linux-arm64.gz"
      sha256 "0d39bc4539c10757170173a1e3e8a4fbc0d523ab5d3e2dbd460ceea84ec3a187"
    else
      url "https://assets.pathors.com/linerelay/0.11.1/linerelay-linux-x64.gz"
      sha256 "e678ed955e38ffbcbf4d21719fc43c47193463cb69142a584cd74e13dab0138e"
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
