class Spandsp < Formula
  desc "spandsp"
  homepage "https://github.com/freeswitch/spandsp"
  url "https://github.com/freeswitch/spandsp/archive/v3.1.2.tar.gz"
  sha256 "644668f459dde4ac5de8e8652fc557b7a50a256fdb7993fa689e9ed8ae64d49e"

  depends_on "autoconf" => :build
  depends_on "automake" => :build
  depends_on "libtool" => :build
  depends_on "libtiff"
  depends_on "libjpeg"
  depends_on "doxygen"

  def install
    # The GitHub tarball ships no configure script, only configure.ac.
    system "./autogen.sh"

    args = ["--disable-dependency-tracking", "--prefix=#{prefix}", "--with-pic"]
    system "./configure", *args
    system "make"
    system "make", "install"
  end
end
