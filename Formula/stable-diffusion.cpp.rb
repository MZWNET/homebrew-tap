class StableDiffusionCpp < Formula
  desc "Diffusion model(SD,Flux,Wan,Qwen Image,Z-Image,...) inference in pure C/C++"
  homepage "https://github.com/leejet/stable-diffusion.cpp"
  url "https://github.com/MZWNET/actions/releases/download/sd-master-1288-addada6/sd-master-1288-addada6-bin-macos-metal-arm64.zip"
  version "0.0.1288_addada6"
  sha256 "b3303a04546bc4b79bc34d602d8874946b7da6373b9b0c4bb9cc571b8d4d8e03"
  license "MIT"
  head "https://github.com/leejet/stable-diffusion.cpp.git"

  depends_on "libomp"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"sd-cli"
    bin.install_symlink libexec/"sd-server"
  end
end
