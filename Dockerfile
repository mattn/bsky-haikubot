# syntax=docker/dockerfile:1.4

FROM golang:1.25 AS build-dev
WORKDIR /go/src/app
RUN apt-get update && apt-get install -y --no-install-recommends mecab-utils mecab-ipadic
COPY --link go.mod go.sum ./
RUN go mod download
# the dictionary takes long to build and changes less often than the bot
COPY --link cmd ./cmd
COPY --link userdic.txt ./
RUN go run ./cmd/mecabdict -out /dic.zip
COPY --link . .
RUN CGO_ENABLED=0 go install -buildvcs=false -trimpath -ldflags '-w -s' .
FROM scratch
COPY --link --from=build-dev /dic.zip /usr/share/bsky-haikubot/dic.zip
COPY --link --from=build-dev /go/bin/bsky-haikubot /go/bin/bsky-haikubot
COPY --from=build-dev /etc/ssl/certs/ca-certificates.crt /etc/ssl/certs/
CMD ["/go/bin/bsky-haikubot", "-dict", "/usr/share/bsky-haikubot/dic.zip"]
