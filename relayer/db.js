const fs = require("fs-extra");

const path = "./data/processed.json";

async function loadDB() {

    const exists = await fs.pathExists(path);

    if (!exists) {
        await fs.outputJson(path, {
            processed: []
        });
    }

    return fs.readJson(path);
}

async function saveNonce(nonce) {

    const db = await loadDB();

    if (!db.processed.includes(nonce)) {
        db.processed.push(nonce);
    }

    await fs.writeJson(path, db, { spaces: 2 });
}

module.exports = {
    loadDB,
    saveNonce
};