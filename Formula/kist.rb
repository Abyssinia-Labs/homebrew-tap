# Written by bin/bump-kist from Kist v0.9.0's checksums, signed
# by Kist's release key 3AE5705FBEDAB5B2. Change bin/bump-kist, not this file.
class Kist < Formula
  # PinkVault's names, linked to kist for one release. kist says first that it
  # is kist now, then runs.
  OLD_NAMES = %w[pinkvault pink].freeze

  desc "Encrypted secrets, variables and files synced across your own devices"
  homepage "https://github.com/Abyssinia-Labs/latem-vault"
  license any_of: ["Apache-2.0", "MIT"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/Abyssinia-Labs/latem-vault/releases/download/v0.9.0/kist_0.9.0_darwin_arm64.tar.gz"
      sha256 "8f40e9c5415d398d72beeb2a07a0c32ceb934f1ec8f91cc20fc3b7145103e580"
    end
    on_intel do
      url "https://github.com/Abyssinia-Labs/latem-vault/releases/download/v0.9.0/kist_0.9.0_darwin_amd64.tar.gz"
      sha256 "4f49eed514e6a002c4373a73666926e3d3d14f6e177a5bdae7efc1485476c078"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Abyssinia-Labs/latem-vault/releases/download/v0.9.0/kist_0.9.0_linux_arm64.tar.gz"
      sha256 "1491d9faf3566f381b6fd6b3bd6a1ea5d5c9c0248dea5bf4c5b7b9d433851ba1"
    end
    on_intel do
      url "https://github.com/Abyssinia-Labs/latem-vault/releases/download/v0.9.0/kist_0.9.0_linux_amd64.tar.gz"
      sha256 "846439e7ef13b5305e132ba681baf3ef90310f79614ece6a94b7e116d32a912a"
    end
  end

  def install
    bin.install "kist"
    # The archive carries kist alone. The caveats name these too.
    OLD_NAMES.each { |name| bin.install_symlink "kist" => name }
  end

  def caveats
    <<~EOS
      PinkVault is Kist now. pinkvault and pink run kist until the next
      release, and say so first.

      kist moves the vault from ~/.pinkvault to ~/.kist on its first run, once
      latem 0.15.0 or later is installed and no service runs for the old
      folder. Run `kist service install` after upgrading: it replaces
      PinkVault's service, and the vault stays put while that one is
      installed. The release notes say more:
        https://github.com/Abyssinia-Labs/latem-vault/releases/tag/v0.9.0
    EOS
  end

  test do
    assert_match "kist #{version} (", shell_output("#{bin}/kist --version")
    OLD_NAMES.each do |name|
      assert_match "kist #{version} (", shell_output("#{bin}/#{name} --version")
    end
  end
end
