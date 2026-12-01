# Single Sign-On for the Home Lab with Authentik — excerpts

Excerpts accompanying the post
[Single Sign-On for the Home Lab with Authentik](https://www.bstjohn.net/blog/homelab-sso-authentik/),
published July 2026.

The files are excerpts as they were when the post was published. This
repository is archived and not maintained, and the files are not a complete or
deployable configuration: the Authentik deployment, the full blueprint and the
migration Job that runs the secret script are not included.

## Where the files came from

From the post's code blocks:

- `apps/authentik/middleware-forwardauth.yaml`
- `apps/authentik/middleware-chain.yaml`
- `apps/sonarr/networkpolicy.yaml`
- `apps/authentik/blueprint-examples.yaml` — the post's three blueprint
  fragments (an OIDC provider, the groups scope mapping and a policy binding),
  one after another. They are entries from a blueprint's `entries:` list, not a
  blueprint on their own.
- `apps/mealie/oidc-env-example.yaml` — the Mealie container's OIDC environment
  variables.
- `migrations/generate-oidc-secret.sh` — the body of one secret-generation
  migration script; `SECRET_NAME`, `NS` and `KEY` are set by the surrounding
  script.

Only the two middleware files have a file name in the post. The other snippets
were given illustrative file names here.

From the configuration repository's history as of 2026-07-10:

- `apps/authentik/middleware-strip-headers.yaml` — verbatim. The post describes
  it but does not print it.
