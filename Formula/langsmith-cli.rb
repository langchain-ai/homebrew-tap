class LangsmithCli < Formula
  desc "Agent-first CLI for querying and managing LangSmith resources"
  homepage "https://github.com/langchain-ai/langsmith-cli"
  url "https://github.com/langchain-ai/langsmith-cli/archive/refs/tags/v0.7.2.tar.gz"
  sha256 "72c96d27430f2a664bfaea01e0b372828159fcff753255db1c3dfea0cef8d783"
  license "MIT"
  head "https://github.com/langchain-ai/langsmith-cli.git", branch: "main"

  bottle do
    root_url "https://ghcr.io/v2/langchain-ai/tap"
    manifest_sha256 "575759525df8c50cce959a15b4321667d394e2cda6f9ac6931d12951ad57549b"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "b7eaa0a27fe6c03bce05cf3f492c8668de4644c915b05a8872c6bf68dcf5a81c"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "9d166e385e0c7a73a349077379872433c75f5df3700cec20984d399bf99446eb"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "925a1a6860d5dbfd52160dbea4d8a3d823eb0cb2678439a5c9766df0e64831f6"
    sha256 cellar: :any,                 x86_64_linux:  "3cf01ac6649dda17392943da229c9de619d4f9bb74fd2f5872fa1b2f02fff9da"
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
