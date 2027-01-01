# Introduction
These files create a template with [Hashicorp Packer](https://developer.hashicorp.com/packer), and a qube
for customising Raspberry Pi images with the [ARM image plugin](https://github.com/solo-io/packer-plugin-arm-image).

| Name | Type | Purpose |
|---|---|---|
| `debian-13-packer` | Template | Packer, Go, qemu |
| `dev-packer` | AppVM | Runs the builds. The plugin is installed in its home directory |

## Create the template
It is cloned from debian-13-xfce. Change `base` in `clone.sls` to use another Debian 13 template.
If it isn't installed, it is downloaded first, which may take some time.
```
sudo qubesctl state.apply packer.clone
sudo qubesctl --skip-dom0 --targets=debian-13-packer state.apply packer.install
```
If a caching proxy is in use (`update_proxy:caching` in the pillar), repository definitions are changed to suit.

## Create the qube
Shut down the template first.
```
sudo qubesctl state.apply packer.create
qvm-volume extend dev-packer:private 20GiB
sudo qubesctl --skip-dom0 --targets=dev-packer state.apply packer.plugins
```
The second command makes room for images, as the default private storage is small.
The last one downloads the plugin source, checks that it is the expected commit, then builds and installs it.
The qube needs network access for this.

## Usage
Builds need root. In `dev-packer`:
```
sudo env PACKER_PLUGIN_PATH=$HOME/.config/packer/plugins packer build image.pkr.hcl
```
Without `PACKER_PLUGIN_PATH`, root doesn't find the plugin. To check that it is found, replace
`build image.pkr.hcl` with `plugins installed`.

Packer 1.11 and later ignore plugins that are simply copied next to the template or the packer binary.
They must be installed with `packer plugins install`, as `plugins.sls` does.

## Updating the plugin
Set `version` and `commit` in `plugins.sls`, and apply it again. To find the commit for a release:
```
git ls-remote https://github.com/solo-io/packer-plugin-arm-image.git 'v0.2.8*'
```

## Hashicorp's signing key
`hashicorp.gpg` expires on 2028-01-09. The fingerprint is
`798A EC65 4E5C 1542 8C8E  42EE AA16 FCBC A621 E701`.
