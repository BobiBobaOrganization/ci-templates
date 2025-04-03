#!/bin/bash

get_docker_image_latest_version() {
    local repository=$1
    local user=$2
    local password=$3
    # Make a POST request to the Docker Hub login endpoint
    response=$(curl -s -H "Content-Type: application/json" -X POST -d "{\"username\": \"${user}\", \"password\": \"${password}\"}" https://hub.docker.com/v2/users/login/)
    # Extract the token from the response
    token=$(echo $response | jq -r .token)
    # Check if the token was successfully extracted
    if [ "$token" == "null" ]; then
        # Login failed. Please check your username and password.
        exit 1
    else
        echo "Login successful"
    fi
    # Fetch the tags from Docker Hub API
    response=$(curl -s -H "Authorization: Bearer $token" "https://hub.docker.com/v2/repositories/${user}/${repository}/tags")
    latest_name=$(echo "$response" | jq -r '.results | map(select(.content_type == "image")) |
max_by(.last_updated) | .name')
    echo "$latest_name"
}

increment_patch_version() {
    local version=$1
    IFS='.' read -r major minor patch <<< "$version"
    patch=$((patch + 1))
    echo "$major.$minor.$patch"
}