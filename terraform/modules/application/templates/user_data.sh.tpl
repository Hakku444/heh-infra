#!/bin/bash
dnf install -y nginx
systemctl enable nginx
systemctl start nginx

cat <<'EOF' > /usr/share/nginx/html/index.html
<!DOCTYPE html>
<html>
  <head><title>${project}-${env}</title></head>
  <body>
    <h1>${project} - ${env}</h1>
  </body>
</html>
EOF
