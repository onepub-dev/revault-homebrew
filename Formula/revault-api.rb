class RevaultApi < Formula
  desc "Stable native API for reVault lockboxes and vaults"
  homepage "https://github.com/onepub-dev/reVault"
  version "0.7.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/onepub-dev/reVault/releases/download/revault-api-v0.7.0/revault-api-native-0.7.0-macos-aarch64.tar.gz"
      sha256 "dae622ae2eaf00d6b07a6c37f6c96a09a728ff22414413adeb56f2f1357ecaa8"
    else
      url "https://github.com/onepub-dev/reVault/releases/download/revault-api-v0.7.0/revault-api-native-0.7.0-macos-x86_64.tar.gz"
      sha256 "a8ebdcc85f8e56c1e81ec2890132d399f8dc9542876ba645bf28aa20c8be0ccc"
    end
  end

  on_linux do
    depends_on "dbus"
    if Hardware::CPU.arm?
      url "https://github.com/onepub-dev/reVault/releases/download/revault-api-v0.7.0/revault-api-native-0.7.0-linux-aarch64-gnu.tar.gz"
      sha256 "353e6eeaf8b4839c94a4bb1287a9d3f4a1a26e9f375be0f58539bb873af9c8bf"
    else
      url "https://github.com/onepub-dev/reVault/releases/download/revault-api-v0.7.0/revault-api-native-0.7.0-linux-x86_64-gnu.tar.gz"
      sha256 "205e5004be1df814f318043e95f4c6f435e870090832668e0b42cbeb6bea95c3"
    end
  end

  def install
    include.install "include/revault_api.h"
    lib.install Dir["lib/*revault_api*"]
  end

  test do
    (testpath/"abi.c").write <<~EOS
      #include <revault_api.h>
      int main(void) { return api_abi_version() == 3 ? 0 : 1; }
    EOS
    system ENV.cc, "abi.c", "-I#{include}", "-L#{lib}", "-lrevault_api", "-o", "abi"
    system "./abi"
  end
end
