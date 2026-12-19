class StableDiffusionCpp < Formula
  desc "Diffusion model(SD,Flux,Wan,Qwen Image,Z-Image,...) inference in pure C/C++"
  homepage "https://github.com/leejet/stable-diffusion.cpp"
  url "https://github.com/MZWNET/actions/releases/download/sd-master-1260-4aaf34b/sd-master-1260-4aaf34b-bin-macos-metal-arm64.zip"
  version "0.0.1260_4aaf34b"
  sha256 "76ac63e7e82495eef4cc79f1d6dabd25ec6f63854f18061399a891a8f1d6045e"
  license "MIT"
  head "https://github.com/leejet/stable-diffusion.cpp.git"

  depends_on "libomp"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"sd-cli"
    bin.install_symlink libexec/"sd-server"
  end
end
