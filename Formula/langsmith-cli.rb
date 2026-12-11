class LangsmithCli < Formula
  desc "Agent-first CLI for querying and managing LangSmith resources"
  homepage "https://github.com/langchain-ai/langsmith-cli"
  url "https://github.com/langchain-ai/langsmith-cli/archive/refs/tags/v0.7.3.tar.gz"
  sha256 "52d7e2cb233def996b0ac7f4cc550cb239bf2b26d1af01f610701df1aa52db7f"
  license "MIT"
  head "https://github.com/langchain-ai/langsmith-cli.git", branch: "main"

  bottle do
    root_url "https://ghcr.io/v2/langchain-ai/tap"
    manifest_sha256 "90006b85a8ca37643363b9248ec9527a12c7d276130ff2fbd854e3da95560392"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "910ec3faed43238eeb3a78468f7497bee3a92963035929c7944d221cd22f8c40"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "e4e9447a9ec5e7643b06fd3c80b76dc4fa845e4209151b3470e826847b9fdd62"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "c96cdc20f89bfcfedcd46ad1b17eb61f1f71eed6087e85f81cb7e5a6262cfb3b"
    sha256 cellar: :any,                 x86_64_linux:  "a37589ef38a7aa4ce66af1ad2d37ee051961a14e338add02204d5df92335efc3"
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
