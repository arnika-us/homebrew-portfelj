class Portfelj < Formula
    desc "IB flex report explorer and XML converter for eDavki"
    license "Proprietary"
    homepage "https://github.com/arnika-us/portfelj"
    version "0.11.0"

    on_arm do
        url "https://github.com/arnika-us/homebrew-portfelj/releases/download/v0.11.0/portfelj-cli-0.11.0-macos-arm64.tar.gz"
        sha256 "fb6f79c48895250d3fe0f8197d3be4268c3df108510177b2989f8c5b3fbd3cf5"
    end

    on_intel do
        url "https://github.com/arnika-us/homebrew-portfelj/releases/download/v0.11.0/portfelj-cli-0.11.0-macos-x64.tar.gz"
        sha256 "469744db88bcffe1837f6b03978d66eb5e8236547fba14c1edd65c5ee2a1578f"
    end

    def install
        bin.install "portfelj"
        generate_completions_from_executable(bin/"portfelj", "completions")
    end
end
