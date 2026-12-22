class HvLang < Formula
  desc "HV (\"H Vigil\") security-hardened systems dialect of H"
  homepage "https://github.com/hlangdev/hv-lang"
  url "https://github.com/hlangdev/hv-lang/archive/refs/tags/v0.0.1.tar.gz"
  sha256 "02bdd390b81dfec1893d0d50683b176d1521f6e125b7b450df176e91e46373b3"
  license "Apache-2.0"
  head "https://github.com/hlangdev/hv-lang.git", branch: "main"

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
