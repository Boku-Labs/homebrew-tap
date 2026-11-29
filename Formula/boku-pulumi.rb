class BokuPulumi < Formula
  desc "Boku Labs build of the Pulumi infrastructure as code CLI"
  homepage "https://github.com/Boku-Labs/pulumi"
  url "https://github.com/Boku-Labs/pulumi/releases/download/v3.278.0-boku.2/pulumi-v3.278.0-boku.2-darwin-arm64.tar.gz"
  version "3.278.0-boku.2"
  sha256 "993ba5f7ec46b1fb8ab3cdce92c16107b181cac49767d3b47a0f591b06a70b64"
  license "Apache-2.0"

  depends_on :macos
  depends_on arch: :arm64

  conflicts_with "pulumi", because: "both install pulumi binaries"

  def install
    bin.install "pulumi", "pulumi-language-nodejs"
  end

  test do
    ENV["PULUMI_SKIP_UPDATE_CHECK"] = "true"
    assert_equal "v#{version}", shell_output("#{bin}/pulumi version").strip
    assert_equal "v#{version}", shell_output("#{bin}/pulumi-language-nodejs -version").strip
  end
end
