class StableDiffusionCpp < Formula
  desc "Diffusion model(SD,Flux,Wan,Qwen Image,Z-Image,...) inference in pure C/C++"
  homepage "https://github.com/leejet/stable-diffusion.cpp"
  url "https://github.com/MZWNET/actions/releases/download/sd-master-1233-571e42f/sd-master-1233-571e42f-bin-macos-metal-arm64.zip"
  version "0.0.1233_571e42f"
  sha256 "bf21f43be5b9c3959e544c3ead03a89c9d9c3fea5c2829bd81d1dcb7f1e06765"
  license "MIT"
  head "https://github.com/leejet/stable-diffusion.cpp.git"

  depends_on "libomp"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"sd-cli"
    bin.install_symlink libexec/"sd-server"
  end
end
