goal: proxy

webserver: ./web/index.html
	webfsd -F -d -p 3000 -m mime.types -r ./web -f index.html

cert:
	mkdir -p .certs
	openssl req -x509 -newkey rsa:2048 -nodes \
      -keyout .certs/my-app.key \
      -out .certs/my-app.crt \
      -days 1 \
      -subj "/CN=a.my-app.com" \
      -addext "subjectAltName=DNS:a.my-app.com,DNS:b.my-app.com"
	cat .certs/my-app.key .certs/my-app.crt > .certs/my-app.pem

certbot-init:
	certbot certonly --standalone \
      --http-01-port=3000 \
      --logs-dir . --config-dir . --work-dir . \
      --agree-tos --email my@email.com \
      --domains mydomain.com

certbot-renew:
	certbot renew \
      --logs-dir . --config-dir . --work-dir .

proxy-node:
	sudo node proxy.mjs

proxy: stunnel

stunnel:
	stunnel stunnel.conf

# Alterntive DNS leve
#     --host-resolver-rules="MAP a.my-app.com 127.0.0.1, MAP b.my-app.com 127.0.0.1"

chrome:
	open -na "Google Chrome" --args \
      --user-data-dir=/tmp/my-app-chrome \
      --host-rules="MAP *.my-app.com:443 127.0.0.1:1443" \
      --ignore-certificate-errors https://a.my-app.com

