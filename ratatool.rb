class Ratatool < Formula
  desc "Tool for random data sampling and generation"
  homepage "https://github.com/spotify/ratatool"
  url "https://github.com/spotify/ratatool/releases/download/v0.4.14/ratatool-cli-0.4.14.tar.gz"
  sha256 "0394d3eef3d4305e0911a6651a2ef2f558b15cd99987122a9c297562903b55cd"

  def install
      lib.install Dir["lib/*.jar"]
      bin.install "bin/ratatool"
  end

  test do
    system "#{bin}/ratatool directSampler"
  end
end
