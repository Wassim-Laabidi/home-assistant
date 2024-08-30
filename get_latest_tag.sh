#!/bin/bash
LATEST_TAG=$(docker inspect --format='{{.RepoTags}}' registry.gitlab.com/wsmlaabidi/home-assistant: | awk -F: '{print $2}' | sort -n | tail -1)
echo "LATEST_TAG=$LATEST_TAG" >> build_vars.env 