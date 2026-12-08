class LangsmithCli < Formula
  desc "Agent-first CLI for querying and managing LangSmith resources"
  homepage "https://github.com/langchain-ai/langsmith-cli"
  url "https://github.com/langchain-ai/langsmith-cli/archive/refs/tags/v0.7.1.tar.gz"
  sha256 "5b47bcfb96471063bc0dbd50ad3dcb7792faf81db2a1ccaadc07f62c5159810b"
  license "MIT"
  head "https://github.com/langchain-ai/langsmith-cli.git", branch: "main"

  bottle do
    root_url "https://ghcr.io/v2/langchain-ai/tap"
    manifest_sha256 "8a053487db729423f332c5d256248e7a9a72ac8c48b2b848cc627ea98a543cd7"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "5784c4f6772f30834097060b537eca9a8dff2a990ed51133f0bd6237de2e91a9"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "0c601294014222ee98ae9ffcd59208de4d4273cc8dc2f1a723201c59f94c2580"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "98cd0b275b3dd84975ba5e14858034dd2384daaebab2172dfe9af076e82008f1"
    sha256 cellar: :any,                 x86_64_linux:  "3f77607beffd03c55caf465c40ba452ca83d8e22c82bc16a5d5c945f0df6c198"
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
