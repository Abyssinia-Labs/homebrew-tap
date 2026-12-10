# Written by bin/bump from latem v0.16.0's checksums, signed by latem's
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
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.16.0/latem_0.16.0_darwin_arm64.tar.gz"
      sha256 "6bb95acd82a8be7bf1b16d594e97e400071c27540c8f7ba40b6a21bd9df2b4fb"
    end
    on_intel do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.16.0/latem_0.16.0_darwin_amd64.tar.gz"
      sha256 "febdfdf30206467e001ae2b5ccd721d2861fa3e2a68b7ddabab5568787e7d6e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.16.0/latem_0.16.0_linux_arm64.tar.gz"
      sha256 "962fc8bde2402fdaba79be24878e31fbb747ca6119e8d533bc1374b454ae76e8"
    end
    on_intel do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.16.0/latem_0.16.0_linux_amd64.tar.gz"
      sha256 "e454eb821743fcf5e2b6ad13ec3adc29e3a5b7683df90b7149208a2a284b9847"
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
