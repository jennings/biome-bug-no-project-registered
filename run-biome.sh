#!/bin/bash

cd app
npm install
cd ..

app/node_modules/@biomejs/cli-*/biome version

cat app/src/file.js | \
	app/node_modules/@biomejs/cli-*/biome \
	check \
	--config-path=app \
	--write \
	--stdin-file-path=app/src/file.js
