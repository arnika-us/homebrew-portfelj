class Portfelj < Formula
    desc "IB flex report explorer and XML converter for eDavki"
    license "Proprietary"
    homepage "https://github.com/arnika-us/portfelj"
    version "0.8.0"

    on_arm do
        url "https://github.com/arnika-us/homebrew-portfelj/releases/download/v0.8.0/portfelj-cli-0.8.0-macos-arm64.tar.gz"
        sha256 "2dad3ec2f328672ef1f38e661782ac93c7eb6ca99853c966700cfaa5a0095579"
    end

    on_intel do
        url "https://github.com/arnika-us/homebrew-portfelj/releases/download/v0.8.0/portfelj-cli-0.8.0-macos-x64.tar.gz"
        sha256 "157ffaf10291a1ef7965133da12b7e331ffdc9b0d6b60ce82996eceb2c63c602"
    end

    def install
        bin.install "portfelj"
        generate_completions_from_executable(bin/"portfelj", "completions")
    end
end
