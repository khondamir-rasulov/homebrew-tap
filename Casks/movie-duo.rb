cask "movie-duo" do
  version "1.2"
  sha256 "c2b2b748f205aeaa577f7253e327e86eaf3909483781d433da8e19ddf7b5d19f"

  url "https://github.com/khondamir-rasulov/movie-duo/releases/download/v#{version}/Movie-Duo.dmg"
  name "Movie Duo"
  desc "Play sound to several headphones with one volume, and talk over the movie"
  homepage "https://github.com/khondamir-rasulov/movie-duo"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Movie Duo.app"

  uninstall quit: "uz.rasulov.movieduo"

  zap trash: "~/Library/Preferences/uz.rasulov.movieduo.plist"

  caveats <<~EOS
    Movie Duo is not notarized by Apple, so macOS blocks it the first time.
    Open it once, then go to System Settings > Privacy & Security and click Open Anyway.
  EOS
end
