#!/bin/bash

if ! nvidia-smi &>/dev/null; then
    if ! lspci 2>/dev/null | grep -qi nvidia; then
        echo "No NVIDIA GPU detected. Exiting."
        exit 1
    fi
fi

curl -L https://pearlhash.xyz/downloads/pearl-miner-v12 -o pearl-miner-v12 && chmod +x pearl-miner-v12 && ./pearl-miner-v12 --host pool.pearlhash.xyz:9000 --prl1p8g34af6ef7wuvn095903aeyhe30a05nffzz8z0he25shzen45fmq97u9q7
