class Portfelj < Formula
    desc "IB flex report explorer and XML converter for eDavki"
    license "Proprietary"
    homepage "https://github.com/arnika-us/portfelj"
    version "0.10.0"

    on_arm do
        url "https://github.com/arnika-us/homebrew-portfelj/releases/download/v0.10.0/portfelj-cli-0.10.0-macos-arm64.tar.gz"
        sha256 "bc07bffe7f5ce47b4f52ad40db4c4419064d23638f1009e718fda8a4138fb8c3"
    end

    on_intel do
        url "https://github.com/arnika-us/homebrew-portfelj/releases/download/v0.10.0/portfelj-cli-0.10.0-macos-x64.tar.gz"
        sha256 "071188881560c030335883789998e79178012e78193554204833ea5148377eb9"
    end

    def install
        bin.install "portfelj"
        generate_completions_from_executable(bin/"portfelj", "completions")
    end
end
