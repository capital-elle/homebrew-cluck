class Cluck < Formula
  desc "CLU compiler (kinda) and runtime library"
  homepage "https://github.com/capital-elle/cluck"
  url "https://github.com/capital-elle/cluck/releases/download/v0.1.0/cluck-0.1.0-aarch64-apple-darwin.tar.gz"
  sha256 "1cfb60b51a70259c0bf1ee08bd7d618872499fd26fe14f8445431aef2ca8a92c"
  license "MIT"

  depends_on arch: :arm64
  depends_on "llvm@22"
  depends_on macos: :sequoia

  def install
    prefix.install "bin", "lib", "include"
    doc.install "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_equal "cluck #{version}", shell_output("#{bin}/cluck --version").strip
    (testpath/"hello.clu").write <<~CLU
      start_up = proc ()
          stream$putl(stream$primary_output(), "hello from cluck")
      end start_up
    CLU
    system bin/"cluck", "build", "hello.clu", "-o", "hello"
    assert_equal "hello from cluck\n", shell_output("./hello")
  end
end
