#!/usr/bin/env bash
set -e

echo "Paste and run the join command generated on master, for example:"
echo "sudo kubeadm join <MASTER_PRIVATE_IP>:6443 --token <TOKEN> --discovery-token-ca-cert-hash sha256:<HASH>"
