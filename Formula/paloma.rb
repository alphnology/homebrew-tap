# Release binaries from alphnology/paloma; update URLs and verified checksums together.
class Paloma < Formula
  desc "WhatsApp Cloud API from your terminal"
  homepage "https://github.com/alphnology/paloma"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alphnology/paloma/releases/download/v0.2.0/paloma-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "0d9e0ae721d475ccf07151e229a2316f555539de813908110405e0d8936695ea"
    end
    on_intel do
      url "https://github.com/alphnology/paloma/releases/download/v0.2.0/paloma-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "b451a24afa728d16f597bdb96bf34bc43ebe36b4df8c0c69fe02121ec8f1f5f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alphnology/paloma/releases/download/v0.2.0/paloma-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "942d907cf7eb006e4a6c0ab44c9b5c453e425af6ec0bd5d64a22b7735d8d6639"
    end
    on_intel do
      url "https://github.com/alphnology/paloma/releases/download/v0.2.0/paloma-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4487d7480c86139d2d741187ffcc6b3ab23fee4e628681e661fb7ff076d4e297"
    end
  end

  def install
    bin.install "paloma"
    man1.install Dir["dist-assets/man/*.1"]
    bash_completion.install "dist-assets/completions/paloma.bash" => "paloma"
    zsh_completion.install "dist-assets/completions/_paloma"
    fish_completion.install "dist-assets/completions/paloma.fish"
  end

  test do
    assert_match "paloma #{version}", shell_output("#{bin}/paloma --version")
    assert_match "Usage:", shell_output("#{bin}/paloma --help")
    assert_path_exists man1/"paloma.1"
    assert_path_exists bash_completion/"paloma"
    assert_path_exists zsh_completion/"_paloma"
    assert_path_exists fish_completion/"paloma.fish"
  end
end
