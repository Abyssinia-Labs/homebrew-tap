# Written by bin/bump from latem v0.17.0's checksums, signed by latem's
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
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.17.0/latem_0.17.0_darwin_arm64.tar.gz"
      sha256 "4c623b328be8d85f865ae31c177aca2df6b54d06817142adee2496afff520bac"
    end
    on_intel do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.17.0/latem_0.17.0_darwin_amd64.tar.gz"
      sha256 "3779c22958568adbccc629b479321b3655d3d876866fe66e3c71e364bfaf5678"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.17.0/latem_0.17.0_linux_arm64.tar.gz"
      sha256 "820f3a77d514a63ab0b70557f4c4a90c337cff51c54f29e59a6bcffd4921a987"
    end
    on_intel do
      url "https://github.com/Abyssinia-Labs/latem/releases/download/v0.17.0/latem_0.17.0_linux_amd64.tar.gz"
      sha256 "f0d848931bb241dcb59235e92921393815e570985f0669c3a4f6a534407b86f5"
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
