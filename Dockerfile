FROM docker.n8n.io/n8nio/n8n:1.115.3

USER root
RUN apk add --no-cache su-exec

USER node

EXPOSE 5678

ENTRYPOINT ["n8n"]
CMD ["start"]
