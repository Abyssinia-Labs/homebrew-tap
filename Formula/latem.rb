# Written by bin/bump from latem v0.19.0's checksums, signed by latem's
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
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.19.0/latem_0.19.0_darwin_arm64.tar.gz"
      sha256 "14f651dcd1437294d21596cb7cb6bff2eea857b59b176c537357ef3f169f1fee"
    end
    on_intel do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.19.0/latem_0.19.0_darwin_amd64.tar.gz"
      sha256 "fbb067654a03440b0e44342be4a286fa32faade38dbddd4546d86deb2800eee5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.19.0/latem_0.19.0_linux_arm64.tar.gz"
      sha256 "79e4696ac794a9456aa61fcf5b9d93313078173d86725dc170d23eb0b0d27a59"
    end
    on_intel do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.19.0/latem_0.19.0_linux_amd64.tar.gz"
      sha256 "bd9adf7287838fb36899eaf3dcbc5bdf3de1b8bdc18bdccd8220f992c008eb57"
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
