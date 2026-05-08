# main-repo

Parent repository that composes two **independent** sub-repositories via
**git submodules**:

| Submodule         | Prints           |
|-------------------|------------------|
| `hello-world/`    | `hello world`    |
| `hello-universe/` | `hello universe` |

Each submodule is its own git repository with its own remote, history,
branches, and Dockerfile. You can push to either submodule independently
without touching the other or the parent.

## Layout

```
main-repo/
├── Dockerfile               # main repo's combined image
├── docker-compose.yml       # build all 3 images
├── .gitmodules              # submodule definitions
├── hello-world/             # submodule (independent repo)
│   ├── app.py
│   └── Dockerfile
└── hello-universe/          # submodule (independent repo)
    ├── app.py
    └── Dockerfile
```

## Cloning this repo (with submodules)

```bash
git clone --recurse-submodules <main-repo-url>
# or, if you cloned without submodules:
git submodule update --init --recursive
```

## Building Docker images

### Main image (runs both apps)

```bash
docker build -t main-repo:latest .
docker run --rm main-repo:latest
# hello world
# hello universe
```

### Just one submodule's image (independently)

```bash
docker build -t hello-world:latest    ./hello-world
docker build -t hello-universe:latest ./hello-universe
docker run --rm hello-world:latest      # -> hello world
docker run --rm hello-universe:latest   # -> hello universe
```

### All three at once

```bash
docker compose build
```

## Workflow: independent pushes

Each submodule is a real git repo. To change `hello-world` without
touching `hello-universe` or the main repo:

```bash
cd hello-world
# ...edit app.py...
git add app.py
git commit -m "tweak greeting"
git push origin main          # pushes ONLY to hello-world's remote
```

The parent repo only stores a *pointer* (commit SHA) to each submodule.
To make the parent repo track the new submodule commit:

```bash
cd ..                         # back to main-repo
git add hello-world           # stages the new submodule pointer
git commit -m "Bump hello-world"
git push origin main          # pushes ONLY the parent
```

If you skip that last step, the submodule's own remote still has your
new commit — the parent simply continues to point at the older one.
That's exactly the isolation you want.
