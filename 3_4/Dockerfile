FROM docker:cli

COPY builder.sh /builder.sh

RUN chmod +x /builder.sh

ENTRYPOINT ["/builder.sh"]
