# frozen_string_literal: true

require "tmpdir"

# Formula for the wax design-system analysis CLI.
class Wax < Formula
  desc "Design-system component tracker CLI"
  homepage "https://github.com/Daio-io/wax"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Daio-io/wax/releases/download/v0.14.0-alpha.1/wax-0.14.0-alpha.1-aarch64-apple-darwin.tar.gz"
      sha256 "69ece77daf9b9c33f9c6f107fab8901aaa3530faf66d9792ae8bb6b04496a352"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Daio-io/wax/releases/download/v0.14.0-alpha.1/wax-0.14.0-alpha.1-x86_64-apple-darwin.tar.gz"
      sha256 "b0434985e2a7ce3dc658b174cb9aa3e54fe8d0aeabcede3ab3da370c900151b5"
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
