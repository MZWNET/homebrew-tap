class SamloaderRs < Formula
  desc "Download firmware for Samsung devices"
  homepage "https://github.com/topjohnwu/samloader-rs"
  url "https://github.com/topjohnwu/samloader-rs/releases/download/3.0.0/samloader-v3.0.0-macos-universal.zip"
  version "3.0.0"
  sha256 "1a4f165205556ba0ae118801efc94f64dc6372749a0e487e882388683fdf69d2"
  license "Apache-2.0, MIT"
  head "https://github.com/topjohnwu/samloader-rs.git", branch: "main"

  def install
    bin.install "samloader"
    chmod 0755, bin/"samloader"
  end
end
