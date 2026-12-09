class Chainwall < Formula
  desc "Registry CLI, Lambdascript compiler and language server for Chainwall"
  homepage "https://chainwall.org"
  url "https://github.com/okcontract/chainwall-cli-arbitrum.git",
      revision: "c400a311e1d395204498306911a24c5b5e8eb8b5"
  version "0.3.2"
  license "BUSL-1.1"
  revision 1
  head "https://github.com/okcontract/chainwall-cli-arbitrum.git", branch: "main"

  depends_on "zig" => :build

  # Chainwall is tested against exactly Foundry cast 1.8.6 (src/cli/doctor.zig).
  # Homebrew's foundry formula tracks the latest release, so ship the tested
  # cast privately in libexec and point the chainwall wrapper at it.
  resource "cast" do
    on_macos do
      on_arm do
        url "https://github.com/foundry-rs/foundry/releases/download/v1.8.6/foundry_v1.8.6_darwin_arm64.tar.gz"
        sha256 "d6bc05ee937b4308bded496068728c8ba140abe49dd7527f37e025bc335b91ec"
      end
      on_intel do
        url "https://github.com/foundry-rs/foundry/releases/download/v1.8.6/foundry_v1.8.6_darwin_amd64.tar.gz"
        sha256 "c0b032cdfda5fdce75ab6b782785f3f28aaf431bd55daecfb6437d01369f235e"
      end
    end
    on_linux do
      on_arm do
        url "https://github.com/foundry-rs/foundry/releases/download/v1.8.6/foundry_v1.8.6_linux_arm64.tar.gz"
        sha256 "ca61f3f6e7d635f34e3e174409964d29126fa135794cd84cead8919dd50e0930"
      end
      on_intel do
        url "https://github.com/foundry-rs/foundry/releases/download/v1.8.6/foundry_v1.8.6_linux_amd64.tar.gz"
        sha256 "58850106984038f3a7200f38a4182c8cb423d3a4f4c7848eacbc2453e6bc35fc"
      end
    end
  end

  deny_network_access!

  def fetch
    system "zig", "build", "--fetch=all"
  end

  def install
    system "zig", "build", *std_zig_args(release_mode: :safe)

    resource("cast").stage { (libexec/"foundry/bin").install "cast" }
    (libexec/"bin").install bin/"chainwall"
    (bin/"chainwall").write_env_script libexec/"bin/chainwall",
                                       PATH: "#{libexec}/foundry/bin:$PATH"
  end

  test do
    # HEAD builds print the semantic version from build.zig.zon, not HEAD-<sha>.
    expected = version.head? ? '\d+\.\d+\.\d+' : Regexp.escape(version.to_s)
    assert_match(/^Chainwall #{expected} /, shell_output("#{bin}/chainwall --version"))
    assert_match(/^chainwall-lsp #{expected}$/, shell_output("#{bin}/chainwall-lsp --version"))
    assert_match(/^miniscript #{expected}$/, shell_output("#{bin}/miniscript --version"))

    (testpath/"policy.ls").write "$require($subjectNativeValue <= 250000000000)\n"
    assert_match(/\A0x\h+/, shell_output("#{bin}/miniscript compile #{testpath}/policy.ls"))

    doctor = JSON.parse(shell_output("#{bin}/chainwall doctor --json"))
    cast = doctor["cast"]
    assert doctor["ok"], "chainwall doctor failed: #{cast}"
    tested = cast["testedVersion"]
    found = cast["version"]
    assert cast["testedRelease"], "chainwall needs cast #{tested}, got: #{found}"
  end
end
