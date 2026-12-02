class StableDiffusionCpp < Formula
  desc "Diffusion model(SD,Flux,Wan,Qwen Image,Z-Image,...) inference in pure C/C++"
  homepage "https://github.com/leejet/stable-diffusion.cpp"
  url "https://github.com/MZWNET/actions/releases/download/sd-master-1173-95bb623/sd-master-1173-95bb623-bin-macos-metal-arm64.zip"
  version "0.0.1173_95bb623"
  sha256 "4757af6c24c99cc381ccf2e95f6fcdc93066bc3844d818c9e75b242b5a32125e"
  license "MIT"
  head "https://github.com/leejet/stable-diffusion.cpp.git"

  depends_on "libomp"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"sd-cli"
    bin.install_symlink libexec/"sd-server"
  end
end
