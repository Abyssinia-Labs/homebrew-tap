# Written by bin/bump from latem v0.21.0's checksums, signed by latem's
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
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.21.0/latem_0.21.0_darwin_arm64.tar.gz"
      sha256 "1213e30215806014ac43b1f74d822f0362076cfad4bbb7f1e777b713ebd54889"
    end
    on_intel do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.21.0/latem_0.21.0_darwin_amd64.tar.gz"
      sha256 "a5ae71828a2e41cd3eb4c124279d6515746bd06d63ac3d62fa346cdae8cc1d45"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.21.0/latem_0.21.0_linux_arm64.tar.gz"
      sha256 "f34ae61986927f5823a9fd02c35daa2e851c5bec86481880beb15cfaa233fa8f"
    end
    on_intel do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.21.0/latem_0.21.0_linux_amd64.tar.gz"
      sha256 "a465e37884b8c76461d98059d12cec6a5460fd37b0c9fa0c7e2e53e8206b2535"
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
