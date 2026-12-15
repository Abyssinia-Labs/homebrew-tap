# Written by bin/bump from latem v0.18.0's checksums, signed by latem's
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
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.18.0/latem_0.18.0_darwin_arm64.tar.gz"
      sha256 "bf0a436ac58ef722b33d76d93ac21dc0dd443d923f5f7c9ced31e4637be91029"
    end
    on_intel do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.18.0/latem_0.18.0_darwin_amd64.tar.gz"
      sha256 "6f2c4f2e5bd84ba6184cd8ac3fa877d2a81fbb96b50bb5e0a40a28bab56da91c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.18.0/latem_0.18.0_linux_arm64.tar.gz"
      sha256 "3c0e397d4334ba87cdfb234225648440be0cb9017c433ee4b4d0c6000b0d4fd7"
    end
    on_intel do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.18.0/latem_0.18.0_linux_amd64.tar.gz"
      sha256 "1006985a160728c3399995e8bece1a15721f1d0fb92f25bd7ee201f5123fcf3f"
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
