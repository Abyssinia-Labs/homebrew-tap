# Written by bin/bump-pinkvault from PinkVault v0.8.0's checksums, signed
# by PinkVault's release key 3AE5705FBEDAB5B2. Change bin/bump-pinkvault, not this file.
class Pinkvault < Formula
  # pinkvault's short name, linked to it.
  SHORT_NAMES = %w[pink].freeze

  desc "Encrypted secrets, variables and files synced across your own devices"
  homepage "https://github.com/Abyssinia-Labs/latem-vault"
  license any_of: ["Apache-2.0", "MIT"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/Abyssinia-Labs/latem-vault/releases/download/v0.8.0/pinkvault_0.8.0_darwin_arm64.tar.gz"
      sha256 "083fe17cdf0043cd65436407ff3af73125991959ce5a709e6657aff4fcf4b3f1"
    end
    on_intel do
      url "https://github.com/Abyssinia-Labs/latem-vault/releases/download/v0.8.0/pinkvault_0.8.0_darwin_amd64.tar.gz"
      sha256 "99d28ec9ee2d8a9b449ece8f908cebdfab82333f59774929ea9cbbce029f0e79"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Abyssinia-Labs/latem-vault/releases/download/v0.8.0/pinkvault_0.8.0_linux_arm64.tar.gz"
      sha256 "d3a304018b6cd13a8b72aa04d094de3aea7ca08f4c5f92c38f4070b4c036b1f5"
    end
    on_intel do
      url "https://github.com/Abyssinia-Labs/latem-vault/releases/download/v0.8.0/pinkvault_0.8.0_linux_amd64.tar.gz"
      sha256 "5d2d408e10b5df7270a2578e39c918a450b7977d70e430f7ce580ed01e5967d2"
    end
  end

  def install
    bin.install "pinkvault"
    # Linked here rather than taken from the archive's own links, so the
    # names are this formula's to change. The caveats name them too.
    SHORT_NAMES.each { |name| bin.install_symlink "pinkvault" => name }
  end

  def caveats
    <<~EOS
      pink is a short name for pinkvault: `pink devices` runs
      `pinkvault devices`.

      Since 0.8.0, pinkvault looks for the vault only in ~/.pinkvault. One
      still in ~/.latem-vault or ~/.openvault isn't moved: pinkvault stops
      and says which folder to move. The 0.8.0 release notes say how:
        https://github.com/Abyssinia-Labs/latem-vault/releases/tag/v0.8.0
    EOS
  end

  test do
    assert_match "pinkvault #{version} (", shell_output("#{bin}/pinkvault --version")
    SHORT_NAMES.each do |name|
      assert_match "pinkvault #{version} (", shell_output("#{bin}/#{name} --version")
    end
  end
end
