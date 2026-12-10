# Template for the tap pathorsAI/homebrew-tap. Not a working formula until the release
# workflow fills in the version and sha256 placeholders (scripts/bump-homebrew.ts).
# Homebrew installs do not self-update: LINERELAY_AUTO_UPDATE=0, so `brew upgrade` owns the version.
class Linerelay < Formula
  desc "Read a personal LINE account and approve drafts before they are sent"
  homepage "https://github.com/pathorsAI/linerelay"
  version "0.8.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.8.0/linerelay-darwin-arm64.gz"
      sha256 "74f2fe25424c04d4040ceba13d260c689e8cc47c65013f94898557c8c2ce48c0"
    else
      url "https://assets.pathors.com/linerelay/0.8.0/linerelay-darwin-x64.gz"
      sha256 "f6951093f24018df82891960d69c006e48e59a1bb846e9792f0f12bd596917bb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://assets.pathors.com/linerelay/0.8.0/linerelay-linux-arm64.gz"
      sha256 "f2ec7618e83b246415a66b41fc78f63a463946347d81e9d1ab37de6bb4898e9d"
    else
      url "https://assets.pathors.com/linerelay/0.8.0/linerelay-linux-x64.gz"
      sha256 "a98e2c4ad7bf084c9f655b79826449363f6c4e469a330e0fabca39f1a2f2b5a6"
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
