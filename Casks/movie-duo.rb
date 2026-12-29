cask "movie-duo" do
  version "1.3"
  sha256 "4decb97007088620909ae6591811460ebacce2bbb9f24a0bec7b8bc8d456857d"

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
