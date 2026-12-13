class Widgies < Formula
  desc "MacOS Widget application to have custom widgets"
  homepage "https://github.com/c-plusplus-dev/Widgies"
  head "https://github.com/c-plusplus-dev/Widgies.git", branch: "main"

  depends_on "cmake"
  depends_on "c-plusplus-dev/widgies/widgies-sdk"

  def install
    args = std_cmake_args + [
      "-DWIDGIES_CMAKE_EXECUTABLE=#{Formula["cmake"].opt_bin}/cmake"
    ]

    system "cmake", "-S", ".", "-B", "build",
            "-DCMAKE_BUILD_TYPE=Release",
            *args

    system "cmake", "--build", "build"

    system "cmake", "--install", "build"
  end

  test do
    assert_path_exists "/Applications/Widgies.app/Contents/MacOS/Widgies"
  end
end