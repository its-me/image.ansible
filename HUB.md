<!-- Full Ansible and ansible-core images, plus ansible-lint and Molecule variants -->

# Ansible container images

[Ansible](https://github.com/ansible-community/ansible-build-data) — the full Ansible package: ansible-core, the automation engine and command-line tools, plus the community collections — packaged as a multi-arch container image, plus an ansible-core-only variant and variants with [ansible-lint](https://github.com/ansible/ansible-lint) and [Molecule](https://github.com/ansible/molecule) on top. Built on the official `python:alpine` image with `git` and `openssh-client` included, and rebuilt for every release of [Ansible](https://github.com/ansible-community/ansible-build-data/tags), [ansible-core](https://github.com/ansible/ansible/releases), [ansible-lint](https://github.com/ansible/ansible-lint/releases) and [Molecule](https://github.com/ansible/molecule/releases) respectively.

Source: [github.com/its-me/image.ansible](https://github.com/its-me/image.ansible)

## Images

### ansible

**Dockerfile:** [`Dockerfile`](https://github.com/its-me/image.ansible/blob/main/Dockerfile)\
**Base:** `python:alpine`

The full Ansible package: ansible-core with the command-line tools (`ansible`, `ansible-playbook`, `ansible-galaxy`, ...) and the curated set of community collections (`community.general`, `community.docker`, `ansible.posix`, ...). Install anything else with `ansible-galaxy collection install` or a `requirements.yml`.

```
docker run --rm -v "$PWD:/work" -w /work 1tsme/ansible:latest ansible-playbook -i inventory playbook.yml
```

### core

**Dockerfile:** [`Dockerfile.core`](https://github.com/its-me/image.ansible/blob/main/Dockerfile.core)\
**Base:** `python:alpine`

ansible-core alone: the automation engine and command-line tools (`ansible`, `ansible-playbook`, `ansible-galaxy`, ...) without the community collections. Only the `ansible.builtin` collection is included; install any others with `ansible-galaxy collection install` or a `requirements.yml`.

```
docker run --rm -v "$PWD:/work" -w /work 1tsme/ansible:core ansible-playbook -i inventory playbook.yml
```

### lint

**Dockerfile:** [`Dockerfile.lint`](https://github.com/its-me/image.ansible/blob/main/Dockerfile.lint)\
**Base:** the `ansible:latest` image

Adds [ansible-lint](https://github.com/ansible/ansible-lint) to the full Ansible image, with `ansible-lint` as the entrypoint. Rebuilt for every ansible-lint release on top of the newest Ansible image at that time.

```
docker run --rm -v "$PWD:/work" -w /work 1tsme/ansible:lint playbook.yml
```

### molecule

**Dockerfile:** [`Dockerfile.molecule`](https://github.com/its-me/image.ansible/blob/main/Dockerfile.molecule)\
**Base:** the `ansible:latest` image

Adds [Molecule](https://github.com/ansible/molecule) with the Docker and Podman drivers from [molecule-plugins](https://github.com/ansible-community/molecule-plugins), the Docker CLI and the Podman remote client, with `molecule` as the entrypoint. Both clients drive the host's engine through its mounted socket. The `community.docker`, `containers.podman` and `ansible.posix` collections the drivers use come with the full Ansible package. Rebuilt for every Molecule release on top of the newest Ansible image at that time.

With Docker (`driver: name: docker` in `molecule.yml`):

```
docker run --rm -v "$PWD:/work" -w /work -v /var/run/docker.sock:/var/run/docker.sock 1tsme/ansible:molecule test
```

With Podman (`driver: name: podman`), mounting the host's Podman socket at `/run/podman/podman.sock`, where the image's `CONTAINER_HOST` points; for rootless Podman, start the socket with `systemctl --user start podman.socket` first:

```
podman run --rm -v "$PWD:/work" -w /work -v "$XDG_RUNTIME_DIR/podman/podman.sock:/run/podman/podman.sock" --security-opt label=disable 1tsme/ansible:molecule test
```

## Tags

| Tag | Description |
|-----|-------------|
| `latest` | Latest Ansible release |
| `<version>` | Specific Ansible release (e.g. `15.1.0`) |
| `core` | Latest ansible-core release |
| `core-<version>` | Specific ansible-core release (e.g. `core-2.22.1`) |
| `lint` | Latest ansible-lint release |
| `lint-<version>` | Specific ansible-lint release (e.g. `lint-26.11.1`) |
| `molecule` | Latest Molecule release |
| `molecule-<version>` | Specific Molecule release (e.g. `molecule-26.12.0`) |

Each image carries its own tool's version: the Ansible package version for the base tags, the ansible-core version for `core-*`, the ansible-lint version for `lint-*`, and the Molecule version for `molecule-*`. Pre-releases (alpha, beta and rc) are built too, but only get their version tag (e.g. `16.0.0rc1`, `core-2.23.0rc1`); `latest`, `core`, `lint` and `molecule` always point to a stable release.

## Platforms

`linux/amd64` · `linux/arm64`

## Registries

| Registry | Image |
|----------|-------|
| GitHub Container Registry | [`ghcr.io/its-me/ansible`](https://ghcr.io/its-me/ansible) |
| Docker Hub | [`1tsme/ansible`](https://hub.docker.com/r/1tsme/ansible) |
| Quay.io | [`quay.io/itsme/ansible`](https://quay.io/repository/itsme/ansible) |

## License

[MIT](https://github.com/its-me/image.ansible/blob/main/LICENSE)
