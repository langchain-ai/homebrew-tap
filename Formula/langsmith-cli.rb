class LangsmithCli < Formula
  desc "Agent-first CLI for querying and managing LangSmith resources"
  homepage "https://github.com/langchain-ai/langsmith-cli"
  url "https://github.com/langchain-ai/langsmith-cli/archive/refs/tags/v0.9.0.tar.gz"
  sha256 "37ac6366684eedc709fe0b13d76aa91333181cd2f66326a70dbea6a87c06a17c"
  license "MIT"
  head "https://github.com/langchain-ai/langsmith-cli.git", branch: "main"

  bottle do
    root_url "https://ghcr.io/v2/langchain-ai/tap"
    manifest_sha256 "acf0e4d29a57ba7803b9eb9252c6a794346cafb568e3310fb2cc4f1110e8746a"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "d92c208e3ca1509190ef45710100d5b32bd05c3fe84461d3eaf8c6a8e37c2256"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "123603d1aa5ae4d6ec7d8155de811a408a8f8a317e8a186689f618c2a7a31b2a"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "d36156cafb7ba77a6ab94e913e42d752ddfbc2f2380b57103067b078a9822271"
    sha256 cellar: :any,                 x86_64_linux:  "48cc358d1636debfa76fde7d13e53ec7328a68b05676a67f438ab1392e54ddc5"
  end

  depends_on "go" => :build

  def install
    ldflags = %W[
      -s -w
      -X main.version=#{version}
    ]
    system "go", "build", *std_go_args(output: bin/"langsmith", ldflags:), "./cmd/langsmith"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/langsmith --version")

    output = shell_output("#{bin}/langsmith hub init --type agent --dir myagent --name demo-agent")
    assert_match "scaffolded", output
    assert_predicate testpath/"myagent", :directory?
  end
end
