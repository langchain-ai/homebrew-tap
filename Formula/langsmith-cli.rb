class LangsmithCli < Formula
  desc "Agent-first CLI for querying and managing LangSmith resources"
  homepage "https://github.com/langchain-ai/langsmith-cli"
  url "https://github.com/langchain-ai/langsmith-cli/archive/refs/tags/v0.9.1.tar.gz"
  sha256 "bcb8f23177f5bbc30411923b4ba4798e668d948f80bb9ba2bb0cbcee32f02731"
  license "MIT"
  head "https://github.com/langchain-ai/langsmith-cli.git", branch: "main"

  bottle do
    root_url "https://ghcr.io/v2/langchain-ai/tap"
    manifest_sha256 "130133f4070196aa12658d6ed10ac1aadbf6fa493db3d5d0afdf19dcd52cd7ba"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "e17d64cc358f59d454c1f2440a130970ec5b0d7e93e496518d461380cd2db3a3"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "a5bf06a1626d43357071d61eb3dc264704c58e83d90e5f7398eae5feb122c36c"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "06d57787ab5121c733957d94acab793d94eab9459a03a0948c0c19b2b46d86f8"
    sha256 cellar: :any,                 x86_64_linux:  "d9c8f9c5537fdedf621c72f3f7607c774c059eeb3628ea22b35736caa3ecd51c"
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
