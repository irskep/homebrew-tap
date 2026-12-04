class Squeezelite < Formula
  desc "Headless Squeezebox player for Lyrion Music Server and Music Assistant"
  homepage "https://github.com/ralph-irving/squeezelite"
  # Upstream publishes no tags, so this pins a commit. The version is the one
  # squeezelite -t prints for that commit, with "-" turned into "." for Homebrew.
  url "https://github.com/ralph-irving/squeezelite/archive/b02a9ac77794c9914fa2b70caa98010e9f23cc2d.tar.gz"
  version "2.0.0.1613"
  sha256 "aaba1edae29a5ac2722fd71945aaa97d4406b424d4e710a6eaae0e99ef7c3f33"
  license "GPL-3.0-or-later"

  depends_on "faad2"
  depends_on "flac"
  depends_on "libogg"
  depends_on "libsoxr"
  depends_on "libvorbis"
  depends_on "mpg123"
  depends_on "openssl@3"
  depends_on "opus"
  depends_on "opusfile"
  depends_on "portaudio"

  def install
    # The repo's Makefile.m1 expects vendored libm1/ and includem1/ directories
    # that are not in the tree, so this drives the main Makefile directly.
    # LDADD goes in the environment, not on the make command line: a
    # command-line LDADD would override the Makefile's += of the codec libs.
    ENV["LDADD"] = "-lpthread -lm -framework CoreAudio -framework AudioToolbox " \
                   "-framework AudioUnit -framework Carbon"
    deps = %w[faad2 flac libogg libsoxr libvorbis mpg123 openssl@3 opus opusfile portaudio]
           .map { |name| Formula[name] }
    includes = deps.map { |f| "-I#{f.opt_include}" }
    # opus.h and opusfile.h sit under include/opus/ in their kegs, and
    # squeezelite includes them without the directory.
    includes += [Formula["opus"], Formula["opusfile"]].map { |f| "-I#{f.opt_include}/opus" }
    libs = deps.map { |f| "-L#{f.opt_lib}" }
    system "make",
           "CFLAGS=-Wall -fPIC -O2 -fcommon -std=gnu99 #{includes.join(" ")}",
           "LDFLAGS=#{libs.join(" ")}",
           "OPTS=-DPORTAUDIO -DLINKALL -DRESAMPLE -DDSD -DOPUS -DUSE_SSL -DNO_MAD"
    bin.install "squeezelite"
    man1.install "doc/squeezelite.1"

    # The service reads its flags from a config file, since the server address
    # and player name differ per machine.
    (buildpath/"squeezelite.conf").write <<~EOS
      # Flags for the squeezelite service. Run `squeezelite -h` for the list.
      # With no -s, squeezelite finds the server by broadcast on the local subnet.
      # -C 5 closes the audio device after five idle seconds so other apps can use it.
      # -m pins the player's id; without it, macOS may hand out a new one each start.
      SQUEEZELITE_OPTS="-C 5"
      # SQUEEZELITE_OPTS="-s music.example.com -n 'Living Room Mac' -m aa:bb:cc:dd:ee:ff -C 5"
    EOS
    etc.install "squeezelite.conf"

    (libexec/"squeezelite-service").write <<~EOS
      #!/bin/sh
      # Starts squeezelite with the flags from #{etc}/squeezelite.conf.
      . "#{etc}/squeezelite.conf"
      eval exec "#{opt_bin}/squeezelite" $SQUEEZELITE_OPTS
    EOS
    chmod 0755, libexec/"squeezelite-service"
  end

  service do
    run opt_libexec/"squeezelite-service"
    keep_alive true
    log_path var/"log/squeezelite.log"
    error_log_path var/"log/squeezelite.log"
  end

  def caveats
    <<~EOS
      Edit #{etc}/squeezelite.conf to set the server and player name, then:
        brew services start squeezelite
      List audio outputs with `squeezelite -l`.
    EOS
  end

  test do
    assert_match "Squeezelite 2.0.0-1613", shell_output("#{bin}/squeezelite -t")
  end
end
