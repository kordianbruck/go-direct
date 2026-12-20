FROM golang:1.27-alpine3.25@sha256:8a75a689dd0c842764e6df05ff6d8a06fd2c2824f3668352f747bef28e6b39fa AS builder

COPY ./src $GOPATH/src/
COPY go.mod $GOPATH/src/go.mod
WORKDIR $GOPATH/src/

RUN go build -o /go-direct
RUN chmod +x /go-direct

FROM alpine:3.25@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e
COPY --from=builder /go-direct /go-direct

CMD ["/go-direct"]
