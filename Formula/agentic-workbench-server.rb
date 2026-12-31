class AgenticWorkbenchServer < Formula
  desc "Local server that runs coding agents for Agentic Workbench chat apps"
  homepage "https://github.com/yoophi/agentic-workspace"
  url "https://github.com/yoophi/agentic-workspace/archive/refs/tags/server-v2026.12.1.tar.gz"
  sha256 "6d442361d0d45e1f556b9d4ae225e5a036214dbbafdd626625a3c69808808dd9"

  depends_on "rust" => :build
  depends_on :macos

  def install
    ENV["AGENTIC_WORKBENCH_RELEASE_VERSION"] = version.to_s
    system "cargo", "install", *std_cargo_args(path: "apps/agentic-workbench-server")
  end

  def caveats
    <<~EOS
      Apps start the server when they need it and it stops when idle.
      Agents run through npx, so chat also needs Node.js.
    EOS
  end

  test do
    server = bin/"agentic-workbench-server"
    data = testpath/"data"
    begin
      assert_match version.to_s, shell_output("#{server} ensure --data-dir #{data}")
      assert_match "serving", shell_output("#{server} status --data-dir #{data}")
    ensure
      system server, "stop", "--data-dir", data, "--wait"
    end
  end
end
