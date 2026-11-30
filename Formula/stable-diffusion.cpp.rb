class StableDiffusionCpp < Formula
  desc "Diffusion model(SD,Flux,Wan,Qwen Image,Z-Image,...) inference in pure C/C++"
  homepage "https://github.com/leejet/stable-diffusion.cpp"
  url "https://github.com/MZWNET/actions/releases/download/sd-master-1158-b3319c0/sd-master-1158-b3319c0-bin-macos-metal-arm64.zip"
  version "0.0.1158_b3319c0"
  sha256 "3eed22c485cb733862b2607fe00a5c39a3e26852c078cbd1e170ca0610e13a43"
  license "MIT"
  head "https://github.com/leejet/stable-diffusion.cpp.git"

  depends_on "libomp"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"sd-cli"
    bin.install_symlink libexec/"sd-server"
  end
end
