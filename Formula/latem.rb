# Written by bin/bump from latem v0.22.0's checksums, signed by latem's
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
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.22.0/latem_0.22.0_darwin_arm64.tar.gz"
      sha256 "46cfc434201c34a1c92ba559726d06fcb5be4c1e16ffd7195b008a37d7e1f7f3"
    end
    on_intel do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.22.0/latem_0.22.0_darwin_amd64.tar.gz"
      sha256 "afd1ba2b207662d351d0ec481161acc247d865e7444e04891d7951a05ce32b6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.22.0/latem_0.22.0_linux_arm64.tar.gz"
      sha256 "a846d7f355425a1df7b2e08f51ba254495600f774bd2d1eb14e31699809e1faf"
    end
    on_intel do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.22.0/latem_0.22.0_linux_amd64.tar.gz"
      sha256 "004c75ea43de6adb322580cd4cce2d7308be5672fcb1fd2e61a7d1767d55fa05"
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
