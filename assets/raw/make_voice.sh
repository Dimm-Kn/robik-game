#!/bin/bash
# Реплики Робика: системный голос macOS (Milena) + обработка «под робота» в ffmpeg.
set -euo pipefail
out="$(cd "$(dirname "$0")/../voice" && pwd)"
tmp="$(mktemp -d)"
line() {  # line <имя> <текст>
  say -v Milena -r 185 -o "$tmp/$1.aiff" "$2"
  ffmpeg -hide_banner -loglevel error -y -i "$tmp/$1.aiff" -filter_complex "
    [0:a]aresample=44100,asetrate=44100*1.24,aresample=44100,atempo=0.86,asplit=2[d][r];
    [r]afftfilt=real='hypot(re,im)*sin(0)':imag='hypot(re,im)*cos(0)':win_size=512:overlap=0.75,volume=1.6[rb];
    [d][rb]amix=inputs=2:weights='1 0.55':normalize=0,
    chorus=0.6:0.9:28:0.35:0.25:2,highpass=f=180,
    silenceremove=start_periods=1:start_threshold=-45dB,areverse,silenceremove=start_periods=1:start_threshold=-45dB,areverse,
    loudnorm=I=-15:TP=-1.5:LRA=7,apad=pad_dur=0.08" -ac 1 -ar 44100 -b:a 96k "$out/$1.mp3"
}
line hello    "Привет! Я Робик. Давай собирать роботов вместе!"
line go       "Поехали!"
line catch1   "Есть!"
line catch2   "Поймал!"
line great    "Супер! Ты молодец!"
line correct  "Отлично! Так держать!"
line oops     "Ой!"
line wrong    "Ой! Попробуй ещё раз."
line hint     "Подсказка: посмотри внимательно на схему."
line next     "Переходим к следующему заданию."
line done     "Задание выполнено!"
line levelup  "Новый уровень! Ты настоящий инженер!"
line idle     "Эй, я тут! Продолжим?"
line again    "Попробуем ещё раз?"
line bye      "До встречи! Возвращайся скорее!"
rm -rf "$tmp"
