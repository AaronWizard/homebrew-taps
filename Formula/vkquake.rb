class Vkquake < Formula
    desc "Vulkan Quake port based on QuakeSpasm"
    homepage "https://github.com/Novum/vkQuake"
    url "https://github.com/Novum/vkQuake/archive/refs/tags/1.33.1.tar.gz"
    sha256 "7032a690e377617974933174640e9eb2ed59352c4b9f3e8dd8ff9c184a0a8caa"
    license "GPL-2.0-only"

    depends_on "meson" => :build
    depends_on "ninja" => :build
    depends_on "flac"
    depends_on "glslang"
    depends_on "libvorbis"
    depends_on "meson"
    depends_on "molten-vk"
    depends_on "mpg123"
    depends_on "opus"
    depends_on "opusfile"
    depends_on "pkgconfig"
    depends_on "sdl2"
    depends_on "spirv-tools"
    depends_on "vulkan-headers"

    def install
        system "meson", "build"
        system "ninja", "-C", "build"
        bin.install "build/vkquake"
    end

    test do
        return false
    end
end
