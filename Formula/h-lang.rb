class HLang < Formula
  desc "H programming language compiler, runtime, and toolchain"
  homepage "https://github.com/hlangdev/h-lang"
  url "https://github.com/hlangdev/h-lang/archive/refs/tags/v0.5.3.tar.gz"
  sha256 "b6134d50333bde4017cdf610954abb5a0d0dda50dd87e3d98c21495c276dc746"
  license "Apache-2.0"
  head "https://github.com/hlangdev/h-lang.git", branch: "main"

  depends_on "llvm"

  on_linux do
    depends_on "gcc"
  end

  def install
    llvm = Formula["llvm"]
    ENV["LLVM_CONFIG"] = llvm.opt_bin/"llvm-config"
    ENV["LLVM_RPATH"] = llvm.opt_lib

    if OS.mac?
      # Keep Homebrew's superenv clang shim ahead of LLVM's clang so macOS
      # SDK sysroot flags are preserved while bootstrap.sh finds llvm-config.
      ENV.append_path "PATH", llvm.opt_bin
    else
      gcc = Formula["gcc"]
      gcc_major = gcc.any_installed_version.major
      ENV.prepend_path "PATH", llvm.opt_bin
      ENV["CC"] = gcc.opt_bin/"gcc-#{gcc_major}"
    end

    system "./scripts/bootstrap.sh"
    system "./scripts/install.sh", "--prefix=#{prefix}", "--no-build"
  end

  test do
    (testpath/"hello.hln").write <<~EOS
      def main()
        puts("hello from H")
      end
    EOS
    system bin/"hlc", testpath/"hello.hln", "-o", testpath/"hello"
    assert_equal "hello from H\n", shell_output(testpath/"hello")
    assert_match "hlc", shell_output("#{bin}/hlc --version")
  end
end
