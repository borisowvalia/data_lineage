#!/bin/bash

DOCS_DIR="docs"
PORT=9090

python3 -m http.server $PORT -d $DOCS_DIR