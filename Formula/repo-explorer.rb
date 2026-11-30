class RepoExplorer < Formula
  desc "Browse local Git repositories in the terminal"
  homepage "https://github.com/yoophi/repo-explorer"
  version "2026.11.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/yoophi/repo-explorer/releases/download/2026.11.0/repo-explorer-2026.11.0-arm64-macos.tar.gz"
    sha256 "c639e967230bf9dc4f01eca63beb2664fc0f9846ad8ebb2188c5d701c36d58aa"
  else
    url "https://github.com/yoophi/repo-explorer/releases/download/2026.11.0/repo-explorer-2026.11.0.tar.gz"
    sha256 "47e488fc3cedac97315778c7ab5f99662eb7b859506b760888c250eeaefac728"
    depends_on "rust" => :build
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "repo-explorer"
    else
      system "cargo", "build", "--release", "--locked", "--manifest-path", "apps/tui/Cargo.toml",
             "--target-dir", "target"
      bin.install "target/release/repo-explorer-tui" => "repo-explorer"
    end
  end

  test do
    assert_equal "repo-explorer #{version}", shell_output("#{bin}/repo-explorer --version").strip
  end
end
