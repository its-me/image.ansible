# Ansible container images

[ansible-core](https://github.com/ansible/ansible) — the Ansible automation engine and command-line tools, without the community collections — packaged as a multi-arch container image, plus variants with [ansible-lint](https://github.com/ansible/ansible-lint) and [Molecule](https://github.com/ansible/molecule) on top. Built on the official `python:alpine` image with `git` and `openssh-client` included, and rebuilt for every release of [ansible-core](https://github.com/ansible/ansible/releases), [ansible-lint](https://github.com/ansible/ansible-lint/releases) and [Molecule](https://github.com/ansible/molecule/releases) respectively.

## Images

### ansible

**Dockerfile:** [`Dockerfile`](Dockerfile)\
**Base:** `python:alpine`

ansible-core and the Ansible command-line tools (`ansible`, `ansible-playbook`, `ansible-galaxy`, ...). Only the `ansible.builtin` collection is included; install any others with `ansible-galaxy collection install` or a `requirements.yml`.

```
docker run --rm -v "$PWD:/work" -w /work ghcr.io/its-me/ansible:latest ansible-playbook -i inventory playbook.yml
```

### lint

**Dockerfile:** [`Dockerfile.lint`](Dockerfile.lint)\
**Base:** the `ansible:latest` image

Adds [ansible-lint](https://github.com/ansible/ansible-lint), with `ansible-lint` as the entrypoint. Rebuilt for every ansible-lint release on top of the newest Ansible image at that time.

```
docker run --rm -v "$PWD:/work" -w /work ghcr.io/its-me/ansible:lint playbook.yml
```

### molecule

**Dockerfile:** [`Dockerfile.molecule`](Dockerfile.molecule)\
**Base:** the `ansible:latest` image

Adds [Molecule](https://github.com/ansible/molecule) with the Docker driver from [molecule-plugins](https://github.com/ansible-community/molecule-plugins) and the Docker CLI, with `molecule` as the entrypoint. The Docker driver uses the `community.docker` collection, which is not included; list it in your project's `requirements.yml`. Rebuilt for every Molecule release on top of the newest Ansible image at that time.

```
docker run --rm -v "$PWD:/work" -w /work -v /var/run/docker.sock:/var/run/docker.sock ghcr.io/its-me/ansible:molecule test
```

## Tags

| Tag | Description |
|-----|-------------|
| `latest` | Latest ansible-core release |
| `<version>` | Specific ansible-core release (e.g. `2.22.1`) |
| `lint` | Latest ansible-lint release |
| `lint-<version>` | Specific ansible-lint release (e.g. `lint-26.11.1`) |
| `molecule` | Latest Molecule release |
| `molecule-<version>` | Specific Molecule release (e.g. `molecule-26.12.0`) |

Each image carries its own tool's version: the ansible-core version for the base tags, the ansible-lint version for `lint-*`, and the Molecule version for `molecule-*`. Pre-releases (alpha, beta and rc) are built too, but only get their version tag (e.g. `2.23.0rc1`, `lint-27.0.0rc1`); `latest`, `lint` and `molecule` always point to a stable release.

## Platforms

`linux/amd64` · `linux/arm64`

## Registries

| Registry | Image |
|----------|-------|
| GitHub Container Registry | [`ghcr.io/its-me/ansible`](https://ghcr.io/its-me/ansible) |
| Docker Hub | [`1tsme/ansible`](https://hub.docker.com/r/1tsme/ansible) |
| Quay.io | [`quay.io/itsme/ansible`](https://quay.io/repository/itsme/ansible) |

## How it's built

- A daily check (00:00 UTC) finds every upstream release, stable or pre-release, that has no tag in this repository yet: [ansible-core](https://github.com/ansible/ansible/releases) (tags `X.Y.Z`), [ansible-lint](https://github.com/ansible/ansible-lint/releases) (tags `lint-X.Y.Z`) and [Molecule](https://github.com/ansible/molecule/releases) (tags `molecule-X.Y.Z`)
- It runs the ansible releases first and the lint and molecule releases only after them, so those build on the freshly published `ansible:latest`; if an ansible-core release fails, they wait for the next check
- Every release goes through the same `release.yaml` workflow, which picks the Dockerfile and tags for the image, builds every platform, pushes it by digest to GHCR, assembles a multi-arch manifest, then copies it to Docker Hub and Quay.io; it also runs on its own for a pushed tag (the prefix selects the image) or a manual dispatch
- `lint` and `molecule` build on `ansible:latest` and upgrade its Alpine packages, so they pick up whichever ansible-core release is newest when their own release is built; a new ansible-core release alone does not rebuild them
- The repository tag is created once the release is published everywhere, so a failed release is retried by the next check
- `latest`, `lint` and `molecule` only move when the built version is the newest stable upstream release of that image's tool; pre-releases never move them

## License

[MIT](LICENSE)
