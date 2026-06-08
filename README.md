# newvue

Vue 3 application scaffolded with Vite, TypeScript, Docker Compose, and Vitest.

## Stack

- Vue 3
- Vite
- TypeScript
- Docker Compose
- Vitest
- Vue Test Utils
- happy-dom

## Docker Services

The Compose setup has two services:

- `app`: long-running Vite development server
- `tools`: one-shot commands such as tests, type checking, builds, and installs

Both services share the same image, source mount, `node_modules`, working directory, and user mapping. Running commands through `tools` does not stop the development server.

## Development

Start the development server:

```sh
make dev
```

Then open:

```text
http://localhost:5173
```

Stop services:

```sh
make stop
```

## Project Commands

Run commands through the `tools` service using Make:

```sh
make test
make type-check
make build
```

Watch tests:

```sh
make test-watch
```

Install dependencies using the same Node/npm version as the containers:

```sh
make install
make npm ARGS="install -D <package>"
```

## Scripts

- `npm run dev`: start Vite
- `npm run test`: run Vitest once
- `npm run test:watch`: run Vitest in watch mode
- `npm run type-check`: run `vue-tsc`
- `npm run build`: type-check and build production assets
- `npm run preview`: preview the production build

The scripts use `APP_DIR=/app` inside Docker so they run from the mounted project directory even when an IDE launches commands from a temporary Compose path.

## Make Targets

- `make dev`: start the Dockerized Vite dev server
- `make stop`: stop Compose services
- `make test`: run Vitest once
- `make test-watch`: run Vitest in watch mode
- `make type-check`: run `vue-tsc`
- `make build`: type-check and build production assets
- `make install`: run `npm install` through `tools`
- `make npm ARGS="<args>"`: run an arbitrary npm command through `tools`

## IDE Notes

This project keeps `node_modules` visible on the host and bind-mounts it into the container:

```yaml
- ./node_modules:/app/node_modules
```

That lets the IDE resolve Vue, TypeScript, and test dependencies while the project still runs through Docker.

For JetBrains/WebStorm, configure a Docker Compose Node interpreter with:

- Compose file: `docker-compose.yml`
- Service for dev server: `app`
- Service for one-shot commands: `tools`
- Node path: `/usr/local/bin/node`
- Package manager: `npm`

If imports remain unresolved after dependency changes, invalidate IDE caches and restart.

## Testing

Component tests live next to source code under `__tests__` directories.

The current test environment is `happy-dom`, configured in `vite.config.js`. It provides DOM APIs for Vue Test Utils while keeping tests fast and browserless.

## Local Node

The intended workflow is Docker-first. Running `npm` directly on the host can work if the host Node version satisfies `package.json`, but using `docker compose run --rm tools ...` keeps commands aligned with the container runtime.
