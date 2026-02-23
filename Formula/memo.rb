class Memo < Formula
  desc "Task stack for your terminal — never lose track of what you were doing"
  homepage "https://github.com/mattmanning/memo"
  url "https://github.com/mattmanning/memo/archive/refs/tags/v0.2.2.tar.gz"
  sha256 "7bd02b50aac617287c8aa304d2cbcc60c46d3e648d2a8ab251544e58b6c0a1ce"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "task stack manager", shell_output("#{bin}/memo --help")
  end
end
