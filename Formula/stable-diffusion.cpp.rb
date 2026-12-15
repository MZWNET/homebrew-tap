class StableDiffusionCpp < Formula
  desc "Diffusion model(SD,Flux,Wan,Qwen Image,Z-Image,...) inference in pure C/C++"
  homepage "https://github.com/leejet/stable-diffusion.cpp"
  url "https://github.com/MZWNET/actions/releases/download/sd-master-1247-bb5af6a/sd-master-1247-bb5af6a-bin-macos-metal-arm64.zip"
  version "0.0.1247_bb5af6a"
  sha256 "205c54a0e11f6a2fd1db5d507d6c03179b0eeda5369b481ca0fb75efc3ffa8b6"
  license "MIT"
  head "https://github.com/leejet/stable-diffusion.cpp.git"

  depends_on "libomp"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"sd-cli"
    bin.install_symlink libexec/"sd-server"
  end
end
