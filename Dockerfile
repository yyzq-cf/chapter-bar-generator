FROM nginx:1.27-alpine

ARG APP_VERSION=dev
ENV APP_VERSION=${APP_VERSION}

LABEL org.opencontainers.image.title="chapter-bar-generator" \
      org.opencontainers.image.description="视频章节条生成器：单文件零依赖，纯浏览器本地处理，无需登录即用" \
      org.opencontainers.image.source="https://github.com/yyzq-cf/chapter-bar-generator" \
      org.opencontainers.image.licenses="MIT"

RUN rm -f /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/conf.d/app.conf
COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD wget -q --spider http://127.0.0.1/ || exit 1

STOPSIGNAL SIGQUIT
