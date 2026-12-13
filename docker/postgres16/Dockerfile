ARG BASE_IMAGE=postgres:16-bookworm
FROM ${BASE_IMAGE}

COPY extensions.txt /tmp/extensions.txt
RUN apt-get update \
 && grep -vE '^\s*(#|$)' /tmp/extensions.txt \
    | xargs apt-get install -y --no-install-recommends \
 && rm -rf /var/lib/apt/lists/* /tmp/extensions.txt
