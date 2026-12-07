class CtEditor < Formula
  desc "Visual editor for Cargo.toml files"
  homepage "https://github.com/Freya-TDE/CT-E"
  url "https://github.com/Freya-TDE/CT-E/archive/refs/tags/v0.4.6.tar.gz"
  sha256 "115c57c949d71e56f002db7950a92ae57f3ce3407ee45a8196cdfea9eaf9303e"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/Freya-TDE/CT-E.git", branch: "main"

  depends_on "pkgconf" => :build
  depends_on "rust" => :build
  depends_on "adwaita-icon-theme"
  depends_on "gtk4"
  depends_on "gtksourceview5"

  def install
    system "cargo", "install", *std_cargo_args
    # Symbol für die App, die der DS-Launcher unter Programme anlegt.
    (share/"ct-editor").install "assets/icons/ct-editor-256.png" => "icon.png"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ct-editor --version")
  end
end
