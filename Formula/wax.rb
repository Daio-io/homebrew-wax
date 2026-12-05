# frozen_string_literal: true

require "tmpdir"

# Formula for the wax design-system analysis CLI.
class Wax < Formula
  desc "Design-system component tracker CLI"
  homepage "https://github.com/Daio-io/wax"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Daio-io/wax/releases/download/v0.13.1-alpha.1/wax-0.13.1-alpha.1-aarch64-apple-darwin.tar.gz"
      sha256 "e84cdd6287ac31c1ed95eaba3b6e21c79ab8c3cb0d22a798cfb5cd40707b2703"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Daio-io/wax/releases/download/v0.13.1-alpha.1/wax-0.13.1-alpha.1-x86_64-apple-darwin.tar.gz"
      sha256 "994bb486d5483689c537400ca8ed3614d1fecd096f38bcc84a586c03a808b2fa"
    end
  end

  def install
    bin.install "wax" => "wax"
  end

  def post_install_steps
    Dir.mktmpdir("wax-language-refresh") do |repo_root|
      next if quiet_system bin/"wax", "language", "update", "--all", "--repo-root", repo_root

      opoo "Unable to refresh installed wax language packs after install. Run `wax language update --all` to retry."
    end
  rescue
    opoo "Unable to refresh installed wax language packs after install. Run `wax language update --all` to retry."
  end

  def caveats
    <<~EOS
      Language packs are not bundled with the CLI binary.

      After installing or upgrading wax, Homebrew makes a best-effort attempt
      to refresh already-installed language packs. If that refresh warns or
      cannot complete, run:
        wax language update --all

      After installing wax, run:
        wax init --non-interactive --language compose
        wax language install compose
    EOS
  end

  test do
    assert_match "wax", shell_output("#{bin}/wax --help")
  end
end