class Shunt < Formula
  desc "Automotive and battery-lab ASAM MDF4/MDF4.3 + CAN DBC viewer, logger, and CLI"
  homepage "https://github.com/buntatoes/shunt"
  url "https://github.com/buntatoes/shunt/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "56f83fb8c2534948159fa5b029f4417127eeddc2c9e9bb23b87958c4e2e8cff5"
  license :cannot_represent # LicenseRef-MITNC-1.1 (MIT + No Capture License)
  head "https://github.com/buntatoes/shunt.git", branch: "main"

  depends_on "hlangdev/hlang/h-lang" => :build

  on_linux do
    depends_on "gcc" => :build
  end

  resource "hllibs" do
    url "https://github.com/hlangdev/hllibs/archive/refs/tags/v0.5.5.tar.gz"
    sha256 "2f86cdf1b8b7de7cb0cf5dda6b0179cc49a29db761e9788a1b9dc42d4f141fbb"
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
