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
      url "https://github.com/windlass-rs/dispatcher/releases/download/v0.1.4/dispatch-0.1.4-aarch64-apple-darwin.tar.gz"
      sha256 "b8337dee7e6d1905e3778f91ad5b5c5da504a4332b695a31624c872bbddad8bf"
    end
    on_intel do
      url "https://github.com/windlass-rs/dispatcher/releases/download/v0.1.4/dispatch-0.1.4-x86_64-apple-darwin.tar.gz"
      sha256 "e9452379e74bbfd9bcd6417702e9bcbbbf56f23c177d91a1392d5b6326f39f1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/windlass-rs/dispatcher/releases/download/v0.1.4/dispatch-0.1.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0b3d764e84ceae65f58ab1885b69e8eeec5cc4dd16c38dd8abdb44156c4e30cc"
    end
    on_intel do
      url "https://github.com/windlass-rs/dispatcher/releases/download/v0.1.4/dispatch-0.1.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6560aa2a0212365358d9607504dcb5011b909f488d1ecde9e3f8c62e5171f782"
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
