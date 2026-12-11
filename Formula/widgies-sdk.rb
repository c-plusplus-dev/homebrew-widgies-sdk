class WidgiesSDK < Formula
  desc "Widgies SDK for creating widgets for Widgies"
  homepage "https://github.com/c-plusplus-dev/Widgies"
  head "https://github.com/c-plusplus-dev/Q-Tip.git", branch: "main"
  sha256 "e488c23c61fab46746dd7ca4b1defcb9a778c8bfa5aa72561e50fca109482035"
  license "MIT"

  depends_on "cmake"

  def install
    system "cmake", "-S", "WidgiesSDK", "-B", "build",
            "-DCMAKE_BUILD_TYPE=Release",
           *std_cmake_args

    system "cmake", "--build", "build"

    system "cmake", "--install", "build"
  end

  test do
    assert_path_exists include/"WidgiesSDK/WidgiesSDK.h"
  end
end