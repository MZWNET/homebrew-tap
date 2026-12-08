class StableDiffusionCpp < Formula
  desc "Diffusion model(SD,Flux,Wan,Qwen Image,Z-Image,...) inference in pure C/C++"
  homepage "https://github.com/leejet/stable-diffusion.cpp"
  url "https://github.com/MZWNET/actions/releases/download/sd-master-1204-682da3a/sd-master-1204-682da3a-bin-macos-metal-arm64.zip"
  version "0.0.1204_682da3a"
  sha256 "b6cb959386b045916bbb19f0b9a7bb22ed3a59eac736e74ce65d80abaefbbb11"
  license "MIT"
  head "https://github.com/leejet/stable-diffusion.cpp.git"

  depends_on "libomp"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"sd-cli"
    bin.install_symlink libexec/"sd-server"
  end
end
