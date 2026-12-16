class StableDiffusionCpp < Formula
  desc "Diffusion model(SD,Flux,Wan,Qwen Image,Z-Image,...) inference in pure C/C++"
  homepage "https://github.com/leejet/stable-diffusion.cpp"
  url "https://github.com/MZWNET/actions/releases/download/sd-master-1248-c48ce01/sd-master-1248-c48ce01-bin-macos-metal-arm64.zip"
  version "0.0.1248_c48ce01"
  sha256 "c666e3bfa98c8b355ca4ff50ad39c0e25a55b49ce4c20d5e7cbaecfc9a1bd4eb"
  license "MIT"
  head "https://github.com/leejet/stable-diffusion.cpp.git"

  depends_on "libomp"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"sd-cli"
    bin.install_symlink libexec/"sd-server"
  end
end
