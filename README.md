# Automated Wildcard HTTPS Behind NAT with Let's Encrypt — excerpts

Excerpts accompanying the post
[Automated Wildcard HTTPS Behind NAT with Let's Encrypt](https://www.bstjohn.net/blog/wildcard-https-letsencrypt-nat/),
published 2026-03-03.

The files are excerpts as they were when the post was published. This
repository is archived and not maintained, and the files are not a complete or
deployable configuration.

## Where the files came from

Every file on this branch is copied verbatim from a code block in the post:

- `clusters/my-cluster/infrastructure/cert-manager/release.yaml`
- `clusters/my-cluster/infrastructure/godaddy-webhook/release.yaml`
- `clusters/my-cluster/infrastructure/godaddy-webhook/rbac.yaml`
- `clusters/my-cluster/config/certificates/letsencrypt-staging.yaml`
- `clusters/my-cluster/config/certificates/letsencrypt-production.yaml`
- `apps/wildcard-home-cert.yaml`
- `clusters/my-cluster/infrastructure/traefik/release.yaml`
- `apps/immich/ingress.yaml` — the post's example Ingress, which has no caption;
  the file name is illustrative.

The ClusterIssuer email is the placeholder `you@example.com`. The GoDaddy API
credentials secret is created by hand and is not included.
