class LangsmithCli < Formula
  desc "Agent-first CLI for querying and managing LangSmith resources"
  homepage "https://github.com/langchain-ai/langsmith-cli"
  url "https://github.com/langchain-ai/langsmith-cli/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "156849dafd59a401fa3575f7bd652caf818c77c4562ee57d97527ebf7fc3be19"
  license "MIT"
  head "https://github.com/langchain-ai/langsmith-cli.git", branch: "main"

  bottle do
    root_url "https://ghcr.io/v2/langchain-ai/tap"
    manifest_sha256 "b711264850480b22566ae4067a1e1213904d5b8298d7927aa89d26ab18dab5bd"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "c1be623b513e71ca93f85ee773bca9dc7e99afee9749169284dfbe5d5e983687"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "27eb1d81818086543e66b815d9d444b273dcd5f633597fa14af5d7a7e51f3c5d"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "477509f732dc88dc1c9669400b18a01ea98bccb6137a16cd14cf86ce81f284d1"
    sha256 cellar: :any,                 x86_64_linux:  "7710d4cf07c5897b6b472e42c58c12b43884a3559ac917b0afee6577bd468d9c"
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
