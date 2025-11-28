const WebSocket = require("ws");

const wss = new WebSocket.Server({ port: 8080 });
console.log("Servidor ALIANCI.A Online na porta 8080");

let players = {};

wss.on("connection", ws => {
    ws.id = Math.random().toString(36).substr(2,5);
    players[ws.id] = { x:640, y:360, level:1 };

    ws.send(JSON.stringify({ type:"welcome", id:ws.id }));

    ws.on("message", msg => {
        let data = JSON.parse(msg);

        if (data.type === "update") {
            players[ws.id].x = data.x;
            players[ws.id].y = data.y;
            players[ws.id].level = data.level;
        }
        
        wss.clients.forEach(client => {
            if (client.readyState === WebSocket.OPEN) {
                client.send(JSON.stringify({ type:"players", players }));
            }
        });
    });

    ws.on("close", () => {
        delete players[ws.id];
    });
});
