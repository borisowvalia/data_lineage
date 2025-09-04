#!/bin/bash

DOCS_DIR="docs"
PROJECT_DIR="base_project"
TARGET_DIR="generate"
SOURCE_DIR="target"

FILES=("catalog.json" "manifest.json" "graph_summary.json" "run_results.json" "semantic_manifest.json")
INDEX="index.html"

cd $PROJECT_DIR
dbt clean
dbt docs generate --target-path ../$DOCS_DIR/$SOURCE_DIR
cd ..

if [ ! -d "$DOCS_DIR/$TARGET_DIR" ]; then
    mkdir -p "$DOCS_DIR/$TARGET_DIR"
    echo "Create $DOCS_DIR/$TARGET_DIR folder"
else
    echo "Folder $DOCS_DIR/$TARGET_DIR already exists"
fi

for file in ${FILES[*]}
do
    cp $DOCS_DIR/$SOURCE_DIR/$file $DOCS_DIR/$TARGET_DIR/$file
done

cp $DOCS_DIR/$INDEX $DOCS_DIR/$TARGET_DIR


# dbt docs generate --no-compile --empty-catalog --static --target-path ../docs/target