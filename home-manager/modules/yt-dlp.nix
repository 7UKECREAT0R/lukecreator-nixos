{config, inputs, pkgs, ...}:
let
  ytdl = pkgs.writeShellApplication {
    name = "ytdl";
    runtimeInputs = [ pkgs.yt-dlp pkgs.ffmpeg ];
    text = ''
      #!/usr/bin/env bash

      directory="/ssd/media-temp"
      echo "(downloading to $directory)"
      cd $directory

      read -r -p "Video URL: " URL
      if [[ -z "$URL" ]]; then
        echo "usage: ytdl <url> - downloads a video and re-encodes to a resolve-friendly format"
        exit 1
      fi

      read -r -p "File name (without extension): " VIDNAME
      if [[ -z "$VIDNAME" ]]; then
        echo "usage: ytdl <url> - downloads a video and re-encodes to a resolve-friendly format"
        exit 1
      fi



      if ! yt-dlp -f "bv*+ba/b" --merge-output-format mkv -o "tmp_$VIDNAME.mkv" "$URL"; then
        echo "aborting because yt-dlp failed"
        exit 1
      fi

      ffmpeg -i "tmp_$VIDNAME.mkv" \
        -c:v av1_nvenc -preset p7 -tune hq -rc vbr -cq 20 -b:v 0 \
        -pix_fmt yuv420p \
        -c:a pcm_s16le \
        "$VIDNAME.mkv"

      rm "tmp_$VIDNAME.mkv"
    '';
  };
in
{
  # yt-dlp.nix
  # -  my yt-dlp script for downloading stuff (+ the actual package)

  home.packages = [
    ytdl # custom shell script package
  ];

}
