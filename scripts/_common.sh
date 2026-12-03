#!/bin/bash

#=================================================
# COMMON VARIABLES AND CUSTOM HELPERS
#=================================================

_set_BasePathOverride() {
    if [[ "$path" == "/" ]]; then
        path_or_null=null
    else
        path_or_null="\"$path\""
    fi

    jq ".BasePathOverride = $path_or_null" "$data_dir/ServerConfig.json" \
        > "$data_dir/ServerConfig.json.tmp"
    mv "$data_dir/ServerConfig.json.tmp" "$data_dir/ServerConfig.json"
    chown $app:$app "$data_dir/ServerConfig.json"
}
