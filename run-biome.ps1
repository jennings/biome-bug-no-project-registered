$biome = "app/node_modules/@biomejs/cli-win32-x64/biome.exe" 

cd app
npm install
cd ..

& $biome version

cat app/src/file.js | `
    & $biome `
    "check" `
    "--config-path=app" `
    "--write" `
    "--stdin-file-path=app/src/file.js"
