# Written by bin/bump from latem v0.20.0's checksums, signed by latem's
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
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.20.0/latem_0.20.0_darwin_arm64.tar.gz"
      sha256 "63e474655b48a6f0ce581bd163b9f3ea23ef89dae6d213e79b8bf9ca39e56415"
    end
    on_intel do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.20.0/latem_0.20.0_darwin_amd64.tar.gz"
      sha256 "d8a517fd7355ff3e8bb1679d2c660941fd4848faec4198f56c20e11e97accefb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.20.0/latem_0.20.0_linux_arm64.tar.gz"
      sha256 "be6afda11b61af36494d7d15379fc24608f3fa10656a1029c7a76dcc5b4fb205"
    end
    on_intel do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.20.0/latem_0.20.0_linux_amd64.tar.gz"
      sha256 "76b45617c78a768babd08c7e1f70702e1a6682c36fbe9e87fc0e692cd4947d0c"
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
