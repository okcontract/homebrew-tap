class Chainwall < Formula
  desc "Registry CLI, Lambdascript compiler and language server for Chainwall"
  homepage "https://chainwall.org"
  url "https://github.com/okcontract/chainwall-cli-arbitrum.git",
      revision: "c400a311e1d395204498306911a24c5b5e8eb8b5"
  version "0.3.2"
  license "BUSL-1.1"
  head "https://github.com/okcontract/chainwall-cli-arbitrum.git", branch: "main"

  depends_on "zig" => :build
  depends_on "foundry"

  deny_network_access!

  def fetch
    system "zig", "build", "--fetch=all"
  end

  def install
    system "zig", "build", *std_zig_args(release_mode: :safe)
  end

  test do
    assert_match "Chainwall #{version}", shell_output("#{bin}/chainwall --version")
    assert_match "chainwall-lsp #{version}", shell_output("#{bin}/chainwall-lsp --version")
    assert_match "miniscript #{version}", shell_output("#{bin}/miniscript --version")

    (testpath/"policy.ls").write "$require($subjectNativeValue <= 250000000000)\n"
    assert_match(/\A0x\h+/, shell_output("#{bin}/miniscript compile #{testpath}/policy.ls"))

    doctor = JSON.parse(shell_output("#{bin}/chainwall doctor --json"))
    assert doctor["ok"], "chainwall doctor failed: #{doctor["cast"]}"
  end
end
