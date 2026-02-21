class Memo < Formula
  desc "Task stack for your terminal — never lose track of what you were doing"
  homepage "https://github.com/mattmanning/memo"
  url "https://github.com/mattmanning/memo/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "695feaefe7edd44b97b43095f26c1ead5363255b04a6db4f86920b2ca9203a04"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "task stack manager", shell_output("#{bin}/memo --help")
  end
end
