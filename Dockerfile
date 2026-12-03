ARG ELIXIR_VERSION=1.20.5
ARG ERLANG_VERSION=29.1.3
ARG DEBIAN_VERSION=trixie-20261123-slim

FROM hexpm/elixir:${ELIXIR_VERSION}-erlang-${ERLANG_VERSION}-debian-${DEBIAN_VERSION} AS build

ENV LANG=C.UTF-8

# install build dependencies
RUN apt update && \
    apt upgrade -y && \
    apt install -y --no-install-recommends build-essential ca-certificates && \
    apt clean -y && rm -rf /var/lib/apt/lists/*

# prepare build dir
RUN mkdir /app
WORKDIR /app

# install hex + rebar
RUN mix local.hex --force && \
    mix local.rebar --force

# set build ENV
ENV MIX_ENV=prod

# install mix dependencies
COPY mix.exs mix.lock ./
RUN mix deps.get --only prod
# The config the dependencies compile with. runtime.exs is only read by the
# release, so it's copied in right before it, and a change to it doesn't
# recompile the dependencies.
COPY config/config.exs config/prod.exs config/
RUN mix deps.compile

# build project
COPY lib lib
RUN mix compile

# build release
COPY config/runtime.exs config/
RUN mix release

# prepare release image
FROM debian:${DEBIAN_VERSION} AS app

# Erlang/OTP loads libsctp.so.1 when it starts and prints a warning without it
RUN apt update && \
    apt upgrade -y && \
    apt install --no-install-recommends -y openssl ca-certificates libsctp1 && \
    apt clean -y && rm -rf /var/lib/apt/lists/*

# The release creates /app/tmp when it starts and writes its runtime config
# there, so /app is nobody's.
RUN mkdir /app && chown nobody:nogroup /app
WORKDIR /app

# A --link copy doesn't depend on the layers before it, so a build that has
# them in its cache doesn't have to download them. --link can't look up user
# names, so the owner is nobody:nogroup by ID.
COPY --link --from=build --chown=65534:65534 /app/_build/prod/rel/changeling ./
USER nobody

ENV HOME=/app
ENV LANG=C.UTF-8
ENV PORT=4000
# The release has its cookie in the image, so the node accepts no connections
# from other nodes.
ENV RELEASE_DISTRIBUTION=none
EXPOSE 4000

CMD ["bin/changeling", "start"]

# The image has no HTTP client, so a second VM of the release connects to the
# port.
HEALTHCHECK --interval=30s --start-interval=2s --start-period=30s --timeout=5s --retries=3 \
    CMD bin/changeling eval '{:ok, socket} = :gen_tcp.connect(~c"localhost", String.to_integer(System.fetch_env!("PORT")), []); :gen_tcp.close(socket)'
