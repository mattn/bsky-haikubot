# bsky-haikubot

## Usage

```
$ export HAIKUBOT_PASSWORD=xxxxxxxxxxx
$ ./bsky-haikubot
```

## Installation

```
go install github.com/mattn/bsky-haikubot@latest
```

It needs a dictionary: ipa-neologd and `userdic.txt`, converted for MeCab. To
make `dic.zip`, which `bsky-haikubot` loads from the current directory (see
`-dict`), on Debian:

```
sudo apt install mecab-utils mecab-ipadic
go run ./cmd/mecabdict -out dic.zip
```

The Docker image contains it.

## License

MIT

bep-eng.dic（NVDA 日本語版の辞書） is provided from https://fastapi.metacpan.org/source/MASH/Lingua-JA-Yomi-0.01/lib/Lingua/JA

## Author

Yasuhiro Matsumoto (a.k.a. mattn)
