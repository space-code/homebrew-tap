class Linkctl < Formula
  desc "Check and debug deep links and universal links of iOS apps"
  homepage "https://github.com/space-code/linkctl"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/space-code/linkctl/releases/download/v0.1.0/linkctl-darwin-arm64"
      sha256 "45b9a8be227c5b5e51eaae1becc8f6f4e43c04760b83b27909ac00294ce91df4"
    end
    on_intel do
      url "https://github.com/space-code/linkctl/releases/download/v0.1.0/linkctl-darwin-amd64"
      sha256 "6f64e1ef5efe66971b20cc8d399ffe050979bb9500209a669464ee69e20bdef3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/space-code/linkctl/releases/download/v0.1.0/linkctl-linux-arm64"
      sha256 "d1e9a1e10e5a634f5595276643ebfd0ac624d5ec6681a648492573f13b1b1d31"
    end
    on_intel do
      url "https://github.com/space-code/linkctl/releases/download/v0.1.0/linkctl-linux-amd64"
      sha256 "6387aae646b4bc0e515c3f8984f8a850b39f437ffc7cbae17a4ab3486d0a6d01"
    end
  end

  def install
    bin.install Dir["linkctl-*"].first => "linkctl"
    chmod 0755, bin/"linkctl" # downloaded files are not executable
    generate_completions_from_executable(bin/"linkctl", shell_parameter_format: :cobra)
  end

  test do
    assert_match "linkctl version #{version}", shell_output("#{bin}/linkctl version")

    assert_match "invalid link", shell_output("#{bin}/linkctl debug :// 2>&1", 1)
  end
end
