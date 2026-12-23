FROM ubuntu:24.04 AS build
RUN apt-get update && apt-get install -y --no-install-recommends binutils make nasm
WORKDIR /website
COPY . .
RUN make

FROM curlimages/curl:8.24.0
COPY --from=build /website/build/website /usr/local/bin/website
EXPOSE 9997
ENTRYPOINT ["website", "9997"]
