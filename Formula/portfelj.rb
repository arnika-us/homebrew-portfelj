class Portfelj < Formula
    desc "Command-line tool to explore IB flex reports and convert to CSV and eDavki XML"
    license "Proprietary"
    homepage "https://github.com/arnika-us/portfelj"
    version "0.12.1"

    on_arm do
        url "https://github.com/arnika-us/homebrew-portfelj/releases/download/v0.12.1/portfelj-cli-0.12.1-macos-arm64.tar.gz"
        sha256 "6b748a4508e88b956f9ace0c7345b3b65c50a223ed9ef08bf2a42cbabf8e354a"
    end

    on_intel do
        url "https://github.com/arnika-us/homebrew-portfelj/releases/download/v0.12.1/portfelj-cli-0.12.1-macos-x64.tar.gz"
        sha256 "79c7cf6737b6872913b13b1a12a6385329c20f139ce17099f68f7599f7792931"
    end

    def install
        # Homebrew unpacks the archive into its only directory, PortfeljCLI.app.
        (libexec/"PortfeljCLI.app").install "Contents"
        bin.install_symlink libexec/"PortfeljCLI.app/Contents/MacOS/portfelj"
        generate_completions_from_executable(bin/"portfelj", "completions")
    end
end
