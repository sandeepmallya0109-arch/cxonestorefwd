FROM pierrezemb/gostatic
COPY . /srv/http/
# ECS Express Mode: ALB terminates HTTPS and health-checks GET /ping on the container port.
# -https-promote removed: ALB health checks carry no X-Forwarded-Proto and would be redirected (301).
CMD ["-port","8080","-enable-logging"]
