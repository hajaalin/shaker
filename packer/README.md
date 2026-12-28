# Introduction
These files create a template, with Hashicorp Packer installed as per Packer [instructions](https://developer.hashicorp.com/packer/tutorials/docker-get-started/get-started-install-cli?in=packer%2Fdocker-get-started).
An AppVM named dev-packer is created from that template.

## Template
The template, template-packer, is cloned from the debian-12-minimal template.
If the debian-12-minimal template is not present, it will be downloaded
and installed - this may take some time depending on your net connection.

## Usage
The dev-packer AppVM can be used as a standard AppVM.

## Template creation
Clone the debian-12-minimal template - note the use of `qvm.template_installed` which will install the template if it is not already present
```
sudo qubesctl state.apply packer.clone
```

## Package installation
```
sudo qubesctl --skip-dom0 --targets=template-tailscale state.apply packer.install

```
This state uses `pkg.installed` to install the Packer packages in the template.
Note the use of `pillar.get` to check if a caching proxy is present, and the necessary changes to repository defintions are made using `file.replace` within a jinja command structure.

## Qube creation
`create.sls` is a standard way of creating `dev-packer` - qvm.present is used to create the qube, and preferences and features are set.
```
sudo qubesctl state.apply packer.create
```

## Qube configuration
```
sudo qubesctl --skip-dom0 --targets=dev-packer state.apply packer.plugins
```
Changes to `/rw/config/rc.local` are written using `file.append` to start tailscaled and bring up Tailscale.
To make sure that configuration changes are kept after a qubes restart, [bind-dirs](https://www.qubes-os.org/doc/bind-dirs/) is used.
The configuration file is created using `file.managed`

