FROM python:3.12.8-slim-bookworm@sha256:8859bd6ca943079262c27e38b7119cdacede77c463139a15651dd340087a6cc9

COPY requirements.lock /tmp/requirements.lock
RUN pip install --no-cache-dir --require-hashes -r /tmp/requirements.lock \
 && rm /tmp/requirements.lock
RUN useradd -m -u 1000 -s /bin/bash agent
RUN useradd -M -u 1001 -s /usr/sbin/nologin policy

COPY engine/ /opt/morelife/
RUN chmod -R a+rX /opt/morelife

WORKDIR /app
COPY --chown=agent:agent app/ /app/
RUN chmod -R u+rwX,a+rX /app
CMD ["sleep", "infinity"]
