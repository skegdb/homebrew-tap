class SkegCli < Formula
  desc "Operator tools for skeg (build, inspect, stats)"
  homepage "https://github.com/skegdb/skeg-cli"
  version "0.2.0"
  license "Apache-2.0"

  # aarch64 only. skeg-cli links skeg-vector, whose distance kernels are
  # NEON; an x86_64 build would fall back to the scalar path and is not
  # representative of the published benchmark numbers.
  depends_on arch: :arm64

  if OS.mac?
    url "https://github.com/skegdb/skeg-cli/releases/download/v#{version}/skeg-cli-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "e6f8775eb3bac137d42a2ac1dd7272c3066b3986b4b948b5f67ad2145ad948c1"
  elsif OS.linux?
    url "https://github.com/skegdb/skeg-cli/releases/download/v#{version}/skeg-cli-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "48c683ea88ae145cc443d4aca3c68065ff9bb315651c25ea441dad927d347bd3"
  end

  def install
    bin.install "skeg-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skeg-cli --version")
  end
end
