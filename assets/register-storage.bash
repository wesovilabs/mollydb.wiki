#!/usr/bin/env bash

curl \
  -X POST \
  -H 'Content-Type: application/graphql' \
  -d 'mutation registerI18nDirectory { register(path:"resources/data/i18n",
  name:"i18n"){ name len documents { name } } }' \
  http://localhost:9090/graphql