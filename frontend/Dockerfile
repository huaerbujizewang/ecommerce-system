FROM nginx:alpine
# 删除默认配置
RUN rm /etc/nginx/conf.d/default.conf
# 复制我们的配置
COPY nginx.conf /etc/nginx/conf.d/
# 复制静态页面
COPY index.html /usr/share/nginx/html/

EXPOSE 80
# 添加健康检查
HEALTHCHECK --interval=30s --timeout=3s CMD curl -f http://localhost/ || exit 1