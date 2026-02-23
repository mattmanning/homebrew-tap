class F < Formula
  desc "Task stack for your terminal — f is for focus"
  homepage "https://github.com/mattmanning/f"
  url "https://github.com/mattmanning/f/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "7f4a89d81bc14112554f2e9533204a6b5eb7676fea4c5a6693df41f61d2f4623"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "task stack manager", shell_output("#{bin}/f --help")
  end
end
