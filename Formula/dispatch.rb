class Dispatch < Formula
  desc "CLI for Dispatcher, an AI-native, local-first HTTP workbench"
  homepage "https://dispatche.rs/"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/windlass-rs/dispatcher/releases/download/v0.1.3/dispatch-0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "aa3e9957698232a00effa636c0fbb427dd457b50c120bd636b18f1129bdb0e7d"
    end
    on_intel do
      url "https://github.com/windlass-rs/dispatcher/releases/download/v0.1.3/dispatch-0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "9e9528027e3f55a49e0255db9f00577fd4abb07efd7759dd34f3d28a5dcd5d3e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/windlass-rs/dispatcher/releases/download/v0.1.3/dispatch-0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e63654ced5366e93d4b8e93bb5e13faebb40a40cb13fd7070235d12d68e3b21f"
    end
    on_intel do
      url "https://github.com/windlass-rs/dispatcher/releases/download/v0.1.3/dispatch-0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8975970cfa07c6c6fcdf2098d600eeab57f14f67866d3257936229e7118dc51b"
    end
  end

  def install
    bin.install "dispatch"
    generate_completions_from_executable(bin/"dispatch", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dispatch --version")
    system bin/"dispatch", "init", testpath/"ws"
    assert_path_exists testpath/"ws/dispatcher.toml"
  end
end
