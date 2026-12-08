
FROM mysql:8.0

WORKDIR /app

COPY init.sh /app/init.sh

RUN chmod +x /app/init.sh

CMD ["/app/init.sh"]

