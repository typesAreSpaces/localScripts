#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: $(basename "$0") INPUT_VIDEO [OUTPUT.wav]"
  echo "Extracts the audio track of a video as 16-bit PCM WAV."
  echo "Default output: INPUT.wav (same name, .wav extension)"
}

if [[ ${1:-} == --help || ${1:-} == -h ]]; then
  usage
  exit 0
fi
if (( $# < 1 || $# > 2 )); then
  usage >&2
  exit 1
fi

input=$1
output=${2:-"${input%.*}.wav"}

if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "ffmpeg is required. On macOS, install it with: brew install ffmpeg" >&2
  exit 1
fi
if [[ ! -f "$input" ]]; then
  echo "Input file not found: $input" >&2
  exit 1
fi
if [[ "$output" != *.wav ]]; then
  output="$output.wav"
fi
if [[ -e "$output" || -L "$output" ]]; then
  echo "Output already exists; choose another filename: $output" >&2
  exit 1
fi

# Prefix relative paths so filenames beginning with '-' are treated as files.
[[ "$input" == /* ]] || input="./$input"
[[ "$output" == /* ]] || output="./$output"

# -vn: drop video; -map 0:a:0: first audio stream; pcm_s16le: standard WAV.
ffmpeg -hide_banner -loglevel error -nostdin \
  -i "$input" -vn -map 0:a:0 -acodec pcm_s16le "$output"

echo "Audio written to: $output"
