FROM python:3.13-slim AS maker
WORKDIR /work
COPY make.py .
RUN python make.py

FROM nginx:1.30-alpine
COPY --from=maker /work/index.html /usr/share/nginx/html/
