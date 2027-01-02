class HvLang < Formula
  desc "HV (\"H Vigil\") security-hardened systems dialect of H"
  homepage "https://github.com/hlangdev/HV"
  url "https://github.com/hlangdev/HV/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "7f2fa5d2970bb1ee02a867e4a3560388e13d268fa911d1c4fb5d97e3fdfad4fd"
  license "Apache-2.0"
  head "https://github.com/hlangdev/HV.git", branch: "main"

  depends_on "hlangdev/hlang/h-lang"

  on_linux do
    depends_on "gcc"
  end

  def install
    h_lang = Formula["hlangdev/hlang/h-lang"]
    system "make", "build", "HLC=#{h_lang.opt_bin}/hlc"
    system "make", "install", "PREFIX=#{prefix}", "HLC=#{h_lang.opt_bin}/hlc"
  end

  test do
    assert_match "hvc", shell_output("#{bin}/hvc --version")

    (testpath/"smoke.hlv").write <<~EOS
      import "std/hv" as hv

      def main() -> I32
        0
      end
    EOS

    h_lang = Formula["hlangdev/hlang/h-lang"]
    ENV["HLC"] = "#{h_lang.opt_bin}/hlc"
    system bin/"hvc", "check", testpath/"smoke.hlv"
    system bin/"hvc", "build", "--attest", testpath/"smoke.hlv", "-o", testpath/"smoke"
    assert_match "VERIFIED OK", shell_output("#{bin}/hvc inspect-bc #{testpath}/smoke")
  end
end
