class SynapseA2a < Formula
  desc "Agent-to-Agent communication protocol for CLI agents"
  homepage "https://github.com/s-hiraoku/synapse-a2a"
  url "https://files.pythonhosted.org/packages/aa/e8/8a2cfefa8e930bfb011b9e180662d1687cdf8eb67cee450dac169984c011/synapse_a2a-0.36.0.tar.gz"
  sha256 "116770b26cb45b8c05459a210d53237a92a2474e24ac8bed2c5ffbc80b7a349e"
  license "MIT"

  depends_on "python@3.12"

  # Prevent Homebrew from rewriting @rpath dylib IDs in native extensions.
  # pydantic_core ships Rust-compiled .so files with @rpath install names
  # that lack headerpad space for Homebrew's absolute path rewriting.
  preserve_rpath

  def install
    venv = libexec/"venv"
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", venv
    system venv/"bin/pip", "install", "--upgrade", "pip"
    system venv/"bin/pip", "install", cached_download

    # Wrapper script delegates to the venv binary
    (bin/"synapse").write <<~SH
      #!/bin/bash
      exec "#{venv}/bin/synapse" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/synapse --version")
  end
end
