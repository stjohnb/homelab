# GitOps for Home Labs with Flux CD and k3s — excerpts

Excerpts accompanying the post
[GitOps for Home Labs with Flux CD and k3s](https://www.bstjohn.net/blog/gitops-homelab-flux-k3s/),
published 2026-03-03 and revised 2026-07-16.

The files are excerpts as they were when the post was published. This
repository is archived and not maintained, and the files are not a complete or
deployable configuration: `apps/kustomization.yaml` lists services whose
manifests are not included, and the Flux bootstrap output (`flux-system/`) is
not included either.

## Where the files came from

From the post's code blocks:

- `clusters/my-cluster/infrastructure-kustomization.yaml`
- `clusters/my-cluster/config-kustomization.yaml`
- `clusters/my-cluster/migrations-kustomization.yaml`
- `clusters/my-cluster/apps-kustomization.yaml`
- `apps/kustomization.yaml` — the post's `resources` list, with the
  `kustomize.config.k8s.io/v1beta1` header added
- `apps/immich/service.yaml`, `apps/immich/ingress.yaml`,
  `apps/immich/kustomization.yaml`
- `apps/home-assistant/service.yaml`, `apps/home-assistant/endpoints.yaml`,
  `apps/home-assistant/ingress.yaml`

From the configuration repository's history as of 2026-07-16, just before the
post was revised:

- `clusters/my-cluster/kustomization.yaml` — verbatim. The post describes it but
  does not print it.
- `apps/immich/deployment.yaml` — trimmed: node scheduling settings
  (`nodeSelector`, `tolerations`, `priorityClassName`) and a comment about them
  were removed because they depend on cluster setup not covered by the post.
