class StableDiffusionCpp < Formula
  desc "Diffusion model(SD,Flux,Wan,Qwen Image,Z-Image,...) inference in pure C/C++"
  homepage "https://github.com/leejet/stable-diffusion.cpp"
  url "https://github.com/MZWNET/actions/releases/download/sd-master-1195-f036d77/sd-master-1195-f036d77-bin-macos-metal-arm64.zip"
  version "0.0.1195_f036d77"
  sha256 "2c2319adc1cfebef23e5c9396f62e64d952779642c90c67b85a2f6c34331fdb5"
  license "MIT"
  head "https://github.com/leejet/stable-diffusion.cpp.git"

  depends_on "libomp"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"sd-cli"
    bin.install_symlink libexec/"sd-server"
  end
end
