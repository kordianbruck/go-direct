FROM golang:1.26-alpine3.25@sha256:4d2cf55d41880773be5cf6ad35fbdd53d3555d44e476a7892594482eac973bbe AS builder

COPY ./src $GOPATH/src/
COPY go.mod $GOPATH/src/go.mod
WORKDIR $GOPATH/src/

RUN go build -o /go-direct
RUN chmod +x /go-direct

FROM alpine:3.25@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e
COPY --from=builder /go-direct /go-direct

CMD ["/go-direct"]
