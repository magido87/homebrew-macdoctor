class Macdoctor < Formula
  desc "Terminal-based Mac health diagnostics tool"
  homepage "https://github.com/magido87/Macdoctor"
  url "https://github.com/magido87/Macdoctor/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "dd239b31a2af70924018311a7137e2257217213ffd6cb31bd2fc9e5d0294b8c0"
  license "MIT"

  depends_on :macos

  def install
    bin.install "macdoctor.sh" => "macdoctor"
  end

  test do
    assert_match "MacDoctor", shell_output("#{bin}/macdoctor --version 2>&1 || true")
  end
end
