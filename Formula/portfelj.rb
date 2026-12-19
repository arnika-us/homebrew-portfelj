class Portfelj < Formula
    desc "IB flex report explorer and XML converter for eDavki"
    license "Proprietary"
    homepage "https://github.com/arnika-us/portfelj"
    version "0.9.0"

    on_arm do
        url "https://github.com/arnika-us/homebrew-portfelj/releases/download/v0.9.0/portfelj-cli-0.9.0-macos-arm64.tar.gz"
        sha256 "d3c3cf8039af7c989c68c153785f63b069c4b9fb677a92bfe137987a0346eefa"
    end

    on_intel do
        url "https://github.com/arnika-us/homebrew-portfelj/releases/download/v0.9.0/portfelj-cli-0.9.0-macos-x64.tar.gz"
        sha256 "f84c22ea8d52a02d1ee1132b2f150972f908cc1b3bf70b91e62b9609073a17a6"
    end

    def install
        bin.install "portfelj"
        generate_completions_from_executable(bin/"portfelj", "completions")
    end
end
