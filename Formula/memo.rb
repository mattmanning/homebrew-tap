class Memo < Formula
  desc "Task stack for your terminal — never lose track of what you were doing"
  homepage "https://github.com/mattmanning/memo"
  url "https://github.com/mattmanning/memo/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "b7e1533ab6615f0e865729b342a80bb21b2d33b9cae0cc4147831b83f9a82eb0"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "task stack manager", shell_output("#{bin}/memo --help")
  end
end
