# start from an image that already has Go
FROM golang:1.26-alpine
# work inside this folder in the container
WORKDIR /app
# copy your code and the static folder in
COPY . .
# compile your code into a program called "server"
RUN go build -o server .
# the port your app listens on
EXPOSE 8000
# start that program
CMD ["./server"]
