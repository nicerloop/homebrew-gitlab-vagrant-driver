class GitlabVagrantDriver < Formula
  desc "Custom GitLab Runner driver that provisions CI jobs in Vagrant VMs"
  homepage "https://github.com/nicerloop/gitlab-vagrant-driver"
  url "https://github.com/nicerloop/gitlab-vagrant-driver/archive/refs/tags/0.0.6.tar.gz"
  sha256 "f14af98730fedc0e62f8f2ea4fbf11557a3da21bd439242dfae69e5f8fdb374a"
  license "MIT"

  def install
    bin.install "bin/gitlab-vagrant-driver"
    share.install "share/templates" => "gitlab-vagrant-driver"
  end

  test do
    system bin/"gitlab-vagrant-driver", "help"
  end
end
