#!/usr/bin/env bash

cd "$(dirname "$0")/.." || exit 1

http_errors=$(grep -rl "package:http" lib/ | grep -v -e core/api -e _repository.dart)

material_errors=$(grep -rl "package:flutter/material" lib/ | grep -e _model.dart -e _repository.dart -e core/api)

if [ -n "$http_errors" ]; then
    echo "$http_errors"
fi

if [ -n "$material_errors" ]; then
    echo "$material_errors"
fi

if [ -n "$http_errors$material_errors" ]; then
    exit 1
fi

exit 0