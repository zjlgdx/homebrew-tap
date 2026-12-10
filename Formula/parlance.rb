class Parlance < Formula
  desc "Rewrite prompts and explain coding agents' output"
  homepage "https://github.com/zjlgdx/parlance"
  url "https://github.com/zjlgdx/parlance/releases/download/v0.7.0/pl-0.7.0-macos-universal.tar.gz"
  sha256 "5d251607ddf8dd6e3ac1f0230dc9c328a074274017365f9354558ada28161c22"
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
