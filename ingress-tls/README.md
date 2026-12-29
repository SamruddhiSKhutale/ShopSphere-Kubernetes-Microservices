# HTTPS ingresses for ArgoCD and Grafana

TLS is terminated at the ingress-nginx AWS load balancer using an ACM wildcard
certificate (`*.805779180306.realhandsonlabs.net`). Apply with:

```bash
kubectl apply -f ingress-tls/
```

ArgoCD must run in insecure (plain HTTP) mode behind the load balancer:

```bash
kubectl patch cm argocd-cmd-params-cm -n argocd --type merge -p '{"data":{"server.insecure":"true"}}'
kubectl rollout restart deploy/argocd-server -n argocd
```

The Kibana ingress lives in `efk-stack/` and is synced by ArgoCD.
