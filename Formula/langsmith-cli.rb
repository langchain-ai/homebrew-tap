class LangsmithCli < Formula
  desc "Agent-first CLI for querying and managing LangSmith resources"
  homepage "https://github.com/langchain-ai/langsmith-cli"
  url "https://github.com/langchain-ai/langsmith-cli/archive/refs/tags/v0.7.0.tar.gz"
  sha256 "cd0df68cda21cd135cdbf49e9d58cb0dc4aba3458ab436820d474e3070e87d1f"
  license "MIT"
  head "https://github.com/langchain-ai/langsmith-cli.git", branch: "main"

  bottle do
    root_url "https://ghcr.io/v2/langchain-ai/tap"
    manifest_sha256 "74337f21a1e2a6b41fffdcf8b3adca6b4641217fcd953aed638e4072d9be1084"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "b005973f5a4edfd9808a749b1317d9692b77257615079609b2366fb1a61880e4"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "7c00c7b58f5ab65db0c49640c8853510f1693923e634c4f3c8cc97de9d318db4"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "f8e4c2aefc054fcbc115ea08d640907459f0c4a201ee7173174eca7e84de243b"
    sha256 cellar: :any,                 x86_64_linux:  "6fdcb94cfd42aac3edbd5b36ca2ce97802b4e12437dfecd25ff03c1c12f7d490"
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
