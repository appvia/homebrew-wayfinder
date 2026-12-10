class Wf < Formula
  desc "CLI for Wayfinder - self-service cloud infrastructure platform"
  homepage "https://getwayfinder.io"
  version "3.5.2"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://on.wayfinder.run/cli/v3.5.2/wf-cli-darwin-amd64.tar.gz"
      sha256 "497ca33bcf0eb7e9cba2d3dbe3620ff7487661590ca68369ba81fa442e65217a"
    end
    on_arm do
      url "https://on.wayfinder.run/cli/v3.5.2/wf-cli-darwin-arm64.tar.gz"
      sha256 "214fa0c7e94456790e7254377ed0be098b5089211642f6c61fa5b0ba942168c7"
    end
  end

  on_linux do
    on_intel do
      url "https://on.wayfinder.run/cli/v3.5.2/wf-cli-linux-amd64.tar.gz"
      sha256 "8b171194c06f39d5cbb3bbc747312898bf13259321e09dc9fffc6bfe5d83bce8"
    end
    on_arm do
      url "https://on.wayfinder.run/cli/v3.5.2/wf-cli-linux-arm64.tar.gz"
      sha256 "18948f82f7f9f306c2ee8be79a6f6e2db5a9e3b26ee5dc628335a7bbb9279a1d"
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
