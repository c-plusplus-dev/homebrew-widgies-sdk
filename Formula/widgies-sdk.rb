class WidgiesSdk < Formula
  desc "Widgies SDK for creating widgets for Widgies"
  homepage "https://github.com/c-plusplus-dev/Widgies"
  head "https://github.com/c-plusplus-dev/Widgies.git", branch: "main"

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