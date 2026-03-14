FROM alpine:latest AS sborka
RUN apk add --no-cache g++
WORKDIR /game_files
COPY . .
RUN g++ -O3 -I src -static -o examGame main.cc Village.cc src/characters/*.cpp

FROM alpine:latest
WORKDIR /game_dir
COPY --from=sborka /game_files/examGame .
CMD ["./examGame"]
