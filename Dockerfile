FROM golang:1.24-alpine AS build
RUN apk add --no-cache git
RUN go install github.com/9seconds/mtg/v2@latest

FROM alpine:3.20
COPY --from=build /go/bin/mtg /usr/local/bin/mtg
EXPOSE 10000
CMD ["mtg", "run", "0.0.0.0:10000", "d28a56c4532aaac896b2cf50850e1ca0"]
