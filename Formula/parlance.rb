class Parlance < Formula
  desc "Rewrite prompts and explain coding agents' output"
  homepage "https://github.com/zjlgdx/parlance"
  url "https://github.com/zjlgdx/parlance/releases/download/v0.7.1/pl-0.7.1-macos-universal.tar.gz"
  sha256 "d256ecd4d315e28bbe676e9563002734b6a2dae12f667e5d6b5bb41146e03d51"
  license "GPL-3.0-or-later"

  depends_on macos: :sonoma

  deny_network_access!

  def install
    bin.install "pl"
    generate_completions_from_executable(bin/"pl", "--generate-completion-script")
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/pl --version").strip
  end
end
