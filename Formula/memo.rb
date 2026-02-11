class Memo < Formula
  desc "Task stack for your terminal — never lose track of what you were doing"
  homepage "https://github.com/mattmanning/memo"
  url "https://github.com/mattmanning/memo/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "813bc1b75c1f001e82be76a37e86ccb470f7a9858f472fb7e5e16a0fb01da15b"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "task stack manager", shell_output("#{bin}/memo --help")
  end
end
