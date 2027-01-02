FROM squidfunk/mkdocs-material:latest AS build

# Установка плагина для мультиязычности
RUN pip install mkdocs-static-i18n

# Копируем всё содержимое в контейнер (хотя можно и монтировать через volume)
COPY . /docs

# Рабочая директория
WORKDIR /docs

RUN mkdocs build

# Для локальной разработки (docker-compose.yml) берётся стадия build с `mkdocs serve`.
# В прод — только готовая статика: `mkdocs serve` подставляет в канонические адреса и sitemap.xml
# свой адрес http://0.0.0.0:8000/, из-за этого поиск не индексировал руководство.
FROM nginx:alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /docs/site /usr/share/nginx/html

EXPOSE 8000
