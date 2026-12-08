# Unison+mcrotk: a fork of the Unison file synchronizer with a clear text interface.
# Modeled on Homebrew's own unison formula; the fork's changes are described at its homepage.
class UnisonMcrotk < Formula
  desc "File synchronization tool, forked for readable root labels and fitted paths"
  homepage "https://github.com/mcrotk/unison"
  url "https://github.com/mcrotk/unison/archive/refs/tags/v2.54.0-mcrotk.tar.gz"
  version "2.54.0+mcrotk"
  sha256 "c3a4a13fe2c5200fb13c0393c597c169c75d6b52e52f99d7cd1685cbe7943621"
  license "GPL-3.0-or-later"
  head "https://github.com/mcrotk/unison.git", branch: "mcrotk"

  depends_on "ocaml" => :build

  # Both formulae install a program called unison.
  conflicts_with "unison", because: "both install a `unison` binary"

  deny_network_access!

  def install
    system "make"
    system "make", "install", "prefix=#{prefix}"
    bin.install "src/unison"
    bin.install "src/unison-fsmonitor" if OS.linux?
    man1.install "man/unison.1"
  end

  test do
    # The fork marks its version with a suffix, e.g. "unison version 2.54.0+mcrotk".
    assert_match version.to_s, shell_output("#{bin}/unison -version")
  end
end
