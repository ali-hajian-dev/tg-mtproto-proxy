FROM golang:1.24-alpine AS build
RUN apk add --no-cache git
RUN go install github.com/9seconds/mtg/v2@latest

FROM alpine:3.20
RUN apk add --no-cache bash
COPY --from=build /go/bin/mtg /usr/local/bin/mtg
EXPOSE 10000
CMD /bin/bash -c 'S=$(mtg generate-secret random-secret) && echo "==== MTG_SECRET: $S" && exec mtg run 0.0.0.0:10000 "$S"'
