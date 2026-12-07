# Written by bin/bump from latem v0.15.0's checksums, signed by latem's
# release key D73938C642AD64D3. Change bin/bump, not this file.
class Latem < Formula
  desc "Self-hosted CI runner with first-class mobile builds"
  homepage "https://latem.dev"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.15.0/latem_0.15.0_darwin_arm64.tar.gz"
      sha256 "1aa556d005297a8c72401a240b90af59f5fbf57799498c332515cc619b103155"
    end
    on_intel do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.15.0/latem_0.15.0_darwin_amd64.tar.gz"
      sha256 "fdb7c58cb14382d349e60e846c5e488bcb88647dc0ab2a3c52f721ba345ceee2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.15.0/latem_0.15.0_linux_arm64.tar.gz"
      sha256 "e3c064a58cb8dcaf6c480eaa22bdcc0a2d911fa5932ece3e941f58680c2068ed"
    end
    on_intel do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.15.0/latem_0.15.0_linux_amd64.tar.gz"
      sha256 "513385744e56869c95b83be6e9e1eff0eb84955a3b4161f8a07e909c915accc7"
    end
  end

  def install
    bin.install "latem"
    # latem's short name: the same binary, by a link beside it.
    bin.install_symlink "latem" => "ltm"
    generate_completions_from_executable(bin/"latem", shell_parameter_format: :cobra)
    generate_completions_from_executable(bin/"ltm", shell_parameter_format: :cobra)
  end

  def caveats
    <<~EOS
      To make this machine a runner:
        latem setup
      (ltm is latem's short name: `ltm setup` is the same command.)

      The service it installs starts #{opt_bin}/latem, which `brew upgrade`
      keeps current, and the running agent moves onto each new version the
      first moment no build is in flight.
    EOS
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/latem version --short").strip
    assert_equal "v#{version}", shell_output("#{bin}/ltm version --short").strip
    # It knows the keg is Homebrew's, and will not write a release into it.
    assert_match "brew upgrade latem", shell_output("#{bin}/latem update 2>&1", 1)
  end
end
