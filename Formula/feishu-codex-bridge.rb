class FeishuCodexBridge < Formula
  desc "Self-hosted Feishu/Lark remote control bridge for Codex Desktop"
  homepage "https://github.com/chengzeli7/feishu-codex-bridge"
  url "https://github.com/chengzeli7/feishu-codex-bridge/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "875c5d75900bf2b080721d9f6d944e599de0545587c7391c21ddb67238a3d841"
  license "Apache-2.0"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    cd libexec do
      system Formula["node"].opt_bin/"npm", "ci", "--omit=dev", "--ignore-scripts", "--no-audit", "--no-fund"
    end

    (bin/"feishu-codex-bridge").write <<~SH
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/feishu-codex-bridge.mjs" "$@"
    SH
  end

  def caveats
    <<~EOS
      Complete guided setup with:
        feishu-codex-bridge init

      ChatGPT Desktop must be installed at /Applications/ChatGPT.app and signed in.
    EOS
  end

  test do
    assert_match "Feishu Codex Bridge v0.1.0", shell_output("#{bin}/feishu-codex-bridge --help")
  end
end
