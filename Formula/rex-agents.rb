class RexAgents < Formula
  desc "Cross-harness peer discovery, messaging, spawning, and fan-out for AI coding agents in Rex"
  homepage "https://github.com/DiversioTeam/rex-agents"
  url "https://github.com/DiversioTeam/rex-agents/releases/download/v0.1.0/rex-agents_0.1.0.tar.gz"
  version "0.1.0"
  sha256 "0789536d2ef05092dcad994abe5f77a6633c9d99013865a9da6b2432fedf7517"
  license "MIT"

  # Intentionally omits `depends_on "node"` so Homebrew does not link a competing
  # Node binary ahead of pnpm/fnm/nvm-managed developer toolchains.
  def install
    libexec.install Dir["libexec/*"]
    (bin/"rex-agents").write <<~SH
      #!/bin/sh
      set -eu
      node="$(command -v node || true)"
      if [ -z "$node" ]; then
        for candidate in "${PNPM_HOME:-}/node" "${PNPM_HOME:-}/bin/node" "$HOME/.local/share/pnpm/node" "/opt/homebrew/bin/node" "/usr/local/bin/node"; do
          [ -n "$candidate" ] && [ -x "$candidate" ] && node="$candidate" && break
        done
      fi
      major="$([ -n "$node" ] && "$node" -p 'process.versions.node.split(".")[0]' 2>/dev/null || true)"
      case "$major" in ''|*[!0-9]*) major=0 ;; esac
      if [ "$major" -lt 20 ]; then
        echo "rex-agents requires Node.js 20+; install it with pnpm env use --global 22 (or fnm/nvm/brew)" >&2
        exit 1
      fi
      exec "$node" "#{opt_libexec}/dist/src/cli.js" "$@"
    SH
  end

  def caveats
    <<~EOS
      Register the rex-agents skill across your installed coding harnesses once:
        rex-agents setup
        rex-agents doctor
    EOS
  end

  test do
    output = shell_output("#{bin}/rex-agents --version 2>&1; true")
    assert_match(/\A(#{Regexp.escape(version.to_s)}|rex-agents requires Node\.js 20\+)/, output)
  end
end
