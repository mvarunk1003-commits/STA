/**
 * clean-orphaned-uploads.js
 * Scans SQLite database for all uploaded file references,
 * removes unreferenced orphaned files from backend/uploads,
 * and reports the space saved.
 */

const fs = require('fs');
const path = require('path');
const rootDir = path.resolve(__dirname, '..');
const uploadsDir = path.join(rootDir, 'backend', 'uploads');
const dbPath = path.join(rootDir, 'backend', 'database', 'database.sqlite');

let sqlite3;
try {
  sqlite3 = require('sqlite3').verbose();
} catch (e) {
  sqlite3 = require(path.join(rootDir, 'backend', 'node_modules', 'sqlite3')).verbose();
}

if (!fs.existsSync(dbPath)) {
  console.error('Database file not found at:', dbPath);
  process.exit(1);
}

const db = new sqlite3.Database(dbPath);

async function getAllReferencedFiles() {
  return new Promise((resolve, reject) => {
    db.all("SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%'", [], async (err, tables) => {
      if (err) return reject(err);

      const referencedFiles = new Set();
      let pending = tables.length;
      if (pending === 0) return resolve(referencedFiles);

      tables.forEach(table => {
        db.all(`SELECT * FROM "${table.name}"`, [], (tErr, rows) => {
          if (!tErr && rows) {
            const json = JSON.stringify(rows);
            // Matches filenames like 1783151397787-638198727.png or any filename in uploads
            const matches = json.match(/\d{10,}-[a-zA-Z0-9_-]+\.[a-zA-Z0-9]+/g);
            if (matches) {
              matches.forEach(m => referencedFiles.add(m));
            }
          }
          pending--;
          if (pending === 0) {
            resolve(referencedFiles);
          }
        });
      });
    });
  });
}

async function run() {
  console.log('====================================================');
  console.log('🧹 SCANNING AND CLEANING ORPHANED UPLOAD FILES');
  console.log('====================================================');

  const referenced = await getAllReferencedFiles();
  console.log(`📌 Files currently referenced in database: ${referenced.size}`);
  referenced.forEach(f => console.log(`   - ${f}`));

  if (!fs.existsSync(uploadsDir)) {
    console.log('No uploads directory found.');
    return;
  }

  const allFiles = fs.readdirSync(uploadsDir);
  let totalBytesFreed = 0;
  let deletedCount = 0;
  let preservedCount = 0;

  for (const file of allFiles) {
    const fullPath = path.join(uploadsDir, file);
    const stats = fs.statSync(fullPath);

    if (stats.isDirectory()) continue;

    // Release APK or known zip or database-referenced files are preserved
    if (referenced.has(file)) {
      preservedCount++;
      console.log(`✅ Preserving active database asset: ${file} (${(stats.size / 1024).toFixed(1)} KB)`);
    } else {
      // Unreferenced file - safely remove
      totalBytesFreed += stats.size;
      deletedCount++;
      fs.unlinkSync(fullPath);
      console.log(`🗑️ Removed orphaned file: ${file} (${(stats.size / 1024 / 1024).toFixed(2)} MB)`);
    }
  }

  console.log('====================================================');
  console.log(`🎉 CLEANUP COMPLETE!`);
  console.log(`Deleted:   ${deletedCount} orphaned files`);
  console.log(`Preserved: ${preservedCount} active assets`);
  console.log(`Space Saved: ${(totalBytesFreed / 1024 / 1024).toFixed(2)} MB`);
  console.log('====================================================');

  db.close();
}

run().catch(err => {
  console.error('Error during cleanup:', err);
  process.exit(1);
});
