class Portfelj < Formula
    desc "Command-line tool to explore IB flex reports and convert to CSV and eDavki XML"
    license "Proprietary"
    homepage "https://github.com/arnika-us/portfelj"
    version "0.12.0"

    on_arm do
        url "https://github.com/arnika-us/homebrew-portfelj/releases/download/v0.12.0/portfelj-cli-0.12.0-macos-arm64.tar.gz"
        sha256 "11a03794ad75eab10e90d8b35b39f8f3fbb05128297737ffdcd4dbb3e73eff34"
    end

    on_intel do
        url "https://github.com/arnika-us/homebrew-portfelj/releases/download/v0.12.0/portfelj-cli-0.12.0-macos-x64.tar.gz"
        sha256 "a6fda1fe86c2391f90f8b72c47df5c618795cd4fa493b220b73ef6e521efaaf2"
    end

    def install
        # Homebrew unpacks the archive into its only directory, PortfeljCLI.app.
        (libexec/"PortfeljCLI.app").install "Contents"
        bin.install_symlink libexec/"PortfeljCLI.app/Contents/MacOS/portfelj"
        generate_completions_from_executable(bin/"portfelj", "completions")
    end
end
