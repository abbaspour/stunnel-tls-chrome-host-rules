import https from 'node:https';
import http from 'node:http';
import { readFileSync } from 'node:fs';

const targetPort = 3000;
const listenPort = 443;

const server = https.createServer(
    {
        key: readFileSync('./.certs/my-app.key'),
        cert: readFileSync('./.certs/my-app.crt'),
    },
    (req, res) => {
        const proxyReq = http.request(
            {
                host: '127.0.0.1',
                port: targetPort,
                path: req.url,
                method: req.method,
                headers: {
                    ...req.headers,
                    'x-forwarded-proto': 'https',
                    'x-forwarded-host': req.headers.host ?? '',
                },
            },
            (proxyRes) => {
                res.writeHead(proxyRes.statusCode ?? 502, proxyRes.headers);
                proxyRes.pipe(res);
            }
        );

        req.pipe(proxyReq);
    }
);

server.listen(listenPort, () => {
    console.log(`HTTPS proxy listening on ${listenPort}`);
});