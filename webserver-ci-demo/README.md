# Webserver Configuration CI Demo

Configuration errors in a web server can break services right after deployment.
In this repository, we automate basic checks on `config/webserver.conf` before any later deployment step happens.
This helps catch missing files, empty configs, or missing required directives early.

## CI/CD in this Repository

### Manual Steps Without Automation
1. Manually checking that `config/webserver.conf` exists and is not empty before copying it to the server.
2. Manually searching for key directives (`server`, `listen`, `port`) to avoid typos.
3. Manually running a config syntax/sanity check before applying changes to the web server.

### CI vs. CD in This Example
- **CI (Continuous Integration):** Automatically running `scripts/check-config.sh` on every push or workflow run to verify the configuration file early.
- **CD (Continuous Delivery / Deployment):** A later automated stage that packages or pushes the verified configuration to staging/production servers and reloads the web server service.

### 3 Advantages for This Scenario
1. Catches broken or empty config files immediately before deployment.
2. Standardizes checks so every change goes through the exact same verification.
3. Saves time and reduces human error during routine SysAdmin updates.

### 3 Best Practices for This Repository
1. Keep configuration and script changes small and focused.
2. Write clear, descriptive commit messages for every change.
3. Keep verification checks fast so feedback arrives within seconds.
