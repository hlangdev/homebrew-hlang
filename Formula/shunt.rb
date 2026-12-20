class Shunt < Formula
  desc "Automotive and battery-lab ASAM MDF4/MDF4.3 + CAN DBC viewer, logger, and CLI"
  homepage "https://github.com/buntatoes/shunt"
  url "https://github.com/buntatoes/shunt/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "56b38234b84d0f2bc913b2304daf23d8c843e5510794e86d9735239662a69f0c"
  license "MIT"
  head "https://github.com/buntatoes/shunt.git", branch: "main"

  depends_on "hlangdev/hlang/h-lang" => :build

  on_linux do
    depends_on "gcc" => :build
  end

  resource "hllibs" do
    url "https://github.com/hlangdev/hllibs/archive/refs/tags/v0.5.0.tar.gz"
    sha256 "09340f11081546ea81580d25662274ab268dfc4afb4e63bffcbc117cff9e17ee"
  end

  def install
    hllibs_dir = buildpath/"vendor/hllibs"
    resource("hllibs").stage hllibs_dir

    inreplace "h.toml", "../hllibs/", "#{hllibs_dir}/"
    rm "h.lock" if File.exist?("h.lock")

    h_lang = Formula["hlangdev/hlang/h-lang"]
    system "make", "build", "cli", "HLC=#{h_lang.opt_bin}/hlc", "HLLIBS_DIR=#{hllibs_dir}"
    bin.install "build/shunt", "build/shunt-cli"
  end

  test do
    system bin/"shunt-cli", "gen-fixtures", testpath/"fixtures"
    assert_match "channels", shell_output("#{bin}/shunt-cli verify #{testpath}/fixtures/bms_adas_v43.mf4")
    system bin/"shunt", "--headless", testpath/"out.ppm", "--tab", "waveforms"
    assert_predicate testpath/"out.ppm", :exist?
    assert_predicate testpath/"out.ppm", :size?
  end
end
