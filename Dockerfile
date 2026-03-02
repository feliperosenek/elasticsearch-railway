ARG ELASTICSEARCH_VERSION=8.19.10

FROM elasticsearch:${ELASTICSEARCH_VERSION}

COPY elasticsearch.yml /usr/share/elasticsearch/config/elasticsearch.yml
COPY roles.yml /usr/share/elasticsearch/config/roles.yml
COPY --chmod=755 entrypoint-new.sh /usr/local/bin/entrypoint-new.sh

USER 0

RUN sed -i 's/\r$//' /usr/local/bin/entrypoint-new.sh

RUN apt-get update && apt-get install -y sudo && \
 echo "elasticsearch ALL=(root) NOPASSWD: /bin/chown" > /etc/sudoers.d/elasticsearch

RUN mkdir -p /esdata && chown 1000:0 /esdata

USER 1000:0

ENTRYPOINT ["/usr/local/bin/entrypoint-new.sh"]
