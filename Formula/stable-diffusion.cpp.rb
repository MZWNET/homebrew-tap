class StableDiffusionCpp < Formula
  desc "Diffusion model(SD,Flux,Wan,Qwen Image,Z-Image,...) inference in pure C/C++"
  homepage "https://github.com/leejet/stable-diffusion.cpp"
  url "https://github.com/MZWNET/actions/releases/download/sd-master-1154-3d0df00/sd-master-1154-3d0df00-bin-macos-metal-arm64.zip"
  version "0.0.1154_3d0df00"
  sha256 "fc5f376df41629d7059c3e89ace8fc8a174a6463362081e729ac9a2aaf8f1075"
  license "MIT"
  head "https://github.com/leejet/stable-diffusion.cpp.git"

  depends_on "libomp"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"sd-cli"
    bin.install_symlink libexec/"sd-server"
  end
end
