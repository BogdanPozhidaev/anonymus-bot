# Publishing a release

1. Review the matching section in [CHANGELOG](../CHANGELOG.md). Check that
   the default tag in `infra/docker-compose.images.yml` and the clone command in
   the README refer to the release. Wait for Infrastructure, Security, Backend,
   Bot and Frontend CI to pass for the release commit.
2. Push an annotated tag such as `v0.1.0`. The Release workflow runs the
   security scans, builds the four Linux amd64/arm64 images in GHCR, and
   verifies installation on clean runner VMs for both architectures. It
   creates a draft GitHub Release from the matching changelog section.
3. For each newly created package, open **Package settings**, then **Change
   visibility** and select **Public**. GHCR creates packages private by default.
   [GitHub package visibility](https://docs.github.com/en/packages/learn-github-packages/configuring-a-packages-access-control-and-visibility)
4. On a clean Linux host with no GHCR sign-in, follow
   [DEPLOYMENT.md](DEPLOYMENT.md) with a dedicated Telegram fixture.
   Record the tag, environment and results. Publish the release draft once
   the images pull without credentials and the documented installation works.

The backend image serves both the backend and the one-shot database migration.
The retention, panel and bot images are independent packages alongside it.
