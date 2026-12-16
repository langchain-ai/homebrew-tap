class LangsmithCli < Formula
  desc "Agent-first CLI for querying and managing LangSmith resources"
  homepage "https://github.com/langchain-ai/langsmith-cli"
  url "https://github.com/langchain-ai/langsmith-cli/archive/refs/tags/v0.8.0.tar.gz"
  sha256 "29b8fd36b2a4f5de3f2195ba16259053110ef82f993420f88c50b1a907359dde"
  license "MIT"
  head "https://github.com/langchain-ai/langsmith-cli.git", branch: "main"

  bottle do
    root_url "https://ghcr.io/v2/langchain-ai/tap"
    manifest_sha256 "632a36d64ab095c0f20e6bacc54b005ef3813b83a72882e66af051248484d7e1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "5688bd67e413d34ba9bcd278dbef59b5d5bb505a848dde1c847cf3144adbc1ea"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "b53eef8a7770ff128a2d7cdbf4dac28603503259fffb2f5ff3a4d0a47db0e573"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "bbcd0a6ae5bb4d5de68776d9ca7ec87ef7ca3d32cff51b04fe44681dff47d099"
    sha256 cellar: :any,                 x86_64_linux:  "3fa06cf1a45af65b7df4518243bf981b22006c1cd5726e1a6c4383fe0a919a58"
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
