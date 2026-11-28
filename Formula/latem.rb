# Written by bin/bump from latem v0.14.1's checksums, signed by latem's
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
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.14.1/latem_0.14.1_darwin_arm64.tar.gz"
      sha256 "65166ea2d6d265a08de365d4675df6616cf0b49c2e40ab7fb9d6318587072047"
    end
    on_intel do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.14.1/latem_0.14.1_darwin_amd64.tar.gz"
      sha256 "1cd264b1aa5260e91a609af17fc6e4aebad46f8c655de7f0470841dcda188868"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.14.1/latem_0.14.1_linux_arm64.tar.gz"
      sha256 "249c753418930c34a22969c0c91ddeb9b17f090a32ea43ff508de45a716e3221"
    end
    on_intel do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.14.1/latem_0.14.1_linux_amd64.tar.gz"
      sha256 "d7af5e5711fff165486bd421d1f7a7da3ded8acb095b6d6f27ea8e17d6f4a76a"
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
