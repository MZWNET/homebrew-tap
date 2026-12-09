class StableDiffusionCpp < Formula
  desc "Diffusion model(SD,Flux,Wan,Qwen Image,Z-Image,...) inference in pure C/C++"
  homepage "https://github.com/leejet/stable-diffusion.cpp"
  url "https://github.com/MZWNET/actions/releases/download/sd-master-1206-baf0da0/sd-master-1206-baf0da0-bin-macos-metal-arm64.zip"
  version "0.0.1206_baf0da0"
  sha256 "aac045fe76fdba065a82a792e77d2ec85809d34ee1c0e207435e4ecbda81c873"
  license "MIT"
  head "https://github.com/leejet/stable-diffusion.cpp.git"

  depends_on "libomp"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"sd-cli"
    bin.install_symlink libexec/"sd-server"
  end
end
