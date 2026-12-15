class Oksolc < Formula
  desc "Solidity compiler and native test runner"
  homepage "https://github.com/okcontract/oksolc"
  url "https://github.com/okcontract/oksolc/archive/63095e750ca07b73d5b10c069ecde48c5380672e.tar.gz"
  version "0.3.0"
  sha256 "ea969873545743d6172995f235f47fedffcb48fd5726135956d3e0d437f1cf36"
  license "GPL-3.0-only"

  depends_on "zig" => :build

  deny_network_access!

  def fetch
    system "zig", "build", "--fetch=all"
  end

  def install
    args = std_zig_args
    # Match Homebrew's deployment target instead of requiring the build host's exact patch level.
    args << "-Dtarget=native-macos.#{MacOS.version}.0" if OS.mac?
    system "zig", "build", "install", "--system", "zig-pkg", *args
    doc.install "COPYRIGHT.txt", "THIRD_PARTY_LICENSES.txt"
  end

  test do
    assert_equal version.to_s, JSON.parse(shell_output("#{bin}/oksolc version --json"))["version"]

    (testpath/"project/test/Native.t.sol").write <<~SOLIDITY
      // SPDX-License-Identifier: UNLICENSED
      pragma solidity >=0.8.0;

      interface Vm {
          function deal(address, uint256) external;
      }

      contract NativeTest {
          function testDeal() external {
              Vm vm = Vm(address(uint160(uint256(keccak256("hevm cheat code")))));
              vm.deal(address(12345), 7);
              require(address(12345).balance == 7);
          }
      }
    SOLIDITY
    result = JSON.parse(shell_output("#{bin}/oksolc test --base-path project --json"))
    assert result["passed"]
    assert_equal 1, result.dig("summary", "passed")
  end
end
