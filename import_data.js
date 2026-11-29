const sqlite3 = require("sqlite3").verbose();
const fs = require("fs");
const path = require("path");

const csvFile = path.join(__dirname, "retail_sales_dataset.csv");
const dbFile = path.join(__dirname, "retail_sales.db");

const db = new sqlite3.Database(dbFile);

const csv = fs.readFileSync(csvFile, "utf8").trim();
const lines = csv.split(/\r?\n/);

const headers = lines[0].split(",").map(h => h.trim());

const columns = headers.map(h =>
    `"${h.replace(/"/g, '""')}" TEXT`
).join(", ");

db.serialize(() => {
    db.run("DROP TABLE IF EXISTS retail_sales");

    db.run(`CREATE TABLE retail_sales (${columns})`);

    const placeholders = headers.map(() => "?").join(", ");

    const stmt = db.prepare(
        `INSERT INTO retail_sales VALUES (${placeholders})`
    );

    for (let i = 1; i < lines.length; i++) {
        const values = lines[i].split(",").map(v => v.trim());
        if (values.length === headers.length) {
            stmt.run(values);
        }
    }

    stmt.finalize(() => {
        db.get("SELECT COUNT(*) AS total FROM retail_sales", (err, row) => {
            if (err) {
                console.error(err.message);
            } else {
                console.log("Import completed!");
                console.log("Total records:", row.total);
            }
            db.close();
        });
    });
});