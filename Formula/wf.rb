class Wf < Formula
  desc "CLI for Wayfinder - self-service cloud infrastructure platform"
  homepage "https://getwayfinder.io"
  version "3.5.1"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://on.wayfinder.run/cli/v3.5.1/wf-cli-darwin-amd64.tar.gz"
      sha256 "27844d95721333c4cd85454ff5d2c33b4ff02046e8599c4b4dccc258389f3ce7"
    end
    on_arm do
      url "https://on.wayfinder.run/cli/v3.5.1/wf-cli-darwin-arm64.tar.gz"
      sha256 "387f1d8634856a7e2dd0e22bfe84e8c6b88b6959bff67ef710bf96f9d34aba5e"
    end
  end

  on_linux do
    on_intel do
      url "https://on.wayfinder.run/cli/v3.5.1/wf-cli-linux-amd64.tar.gz"
      sha256 "fa9092b71ad3ce65e5ec9074edb1262479de574b37c7314f97f5ef0326c364c5"
    end
    on_arm do
      url "https://on.wayfinder.run/cli/v3.5.1/wf-cli-linux-arm64.tar.gz"
      sha256 "79723510e29e9184ccd19bceecfb83fa45b76f28b3fde64f444397492ef8427f"
    end
  end

  def install
    bin.install Dir["wf-cli-*"].first => "wf"
    bin.install_symlink "wf" => "wayfinder"
  end

  test do
    system bin/"wf", "version"
  end
end
