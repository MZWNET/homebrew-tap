class StableDiffusionCpp < Formula
  desc "Diffusion model(SD,Flux,Wan,Qwen Image,Z-Image,...) inference in pure C/C++"
  homepage "https://github.com/leejet/stable-diffusion.cpp"
  url "https://github.com/MZWNET/actions/releases/download/sd-master-1266-da36a8e/sd-master-1266-da36a8e-bin-macos-metal-arm64.zip"
  version "0.0.1266_da36a8e"
  sha256 "80a6178bcf1a223b06416b1c0bd7ef9456870b85c82fc25c72527d413bd932c9"
  license "MIT"
  head "https://github.com/leejet/stable-diffusion.cpp.git"

  depends_on "libomp"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"sd-cli"
    bin.install_symlink libexec/"sd-server"
  end
end
