class Tmuxify < Formula
  desc "Tmux-like stacked window manager for macOS"
  homepage "https://github.com/ojowwalker77/tmuxify"
  url "https://github.com/ojowwalker77/tmuxify.git", tag: "v0.1.0"
  license "MIT"

  depends_on xcode: ["15.0", :build]
  depends_on :macos

  def install
    system "swift", "build", "-c", "release", "--disable-sandbox"
    bin.install ".build/release/Tmuxify" => "tmuxify"
  end

  def caveats
    <<~EOS
      tmuxify requires Accessibility permissions.
      Grant access in System Settings > Privacy & Security > Accessibility.

      Start tmuxify:
        tmuxify

      Prefix key: Ctrl+A (2s timeout)
        n = next window, p = prev window
        0-9 = switch to window N
        x = close window, d = detach
        o = next display, . = move to display
    EOS
  end
end
