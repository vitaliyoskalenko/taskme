# Serves the site built on the developer's computer with `npm run build`: the server has too
# little memory to build it. Deployed by deployMaster in ../backend as the `docs` service.
FROM nginx:alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY build /usr/share/nginx/html
