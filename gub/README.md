# Introduction
These files create two templates with Qubes Split Browser installed following the [ Grand Unified Browser instructions](https://forum.qubes-os.org/t/the-grand-unified-browser/15284)
An AppVM named `bookmarks` and a DVM template name `dvm-gub` are created from the templates.

## Template
The templates, template-gub and template-gub-dvm, are cloned from the debian-12 template.
If the debian-12 template is not present, it will be downloaded
and installed - this may take some time depending on your net connection.

## Firefox configuration
`user.js` was downloaded from the Arkenfox repo.

```
curl -o user_128.0.js https://github.com/arkenfox/user.js/blob/128.0/user.js
```

The Firefox policy file is modified from the instructions. Now it installs the uBlock Origin browser extensions.
`extensions.txt` shows how to add Bitwarden and KeepassXC extensions.

## Template creation
Clone the debian-12 template - note the use of `qvm.template_installed` which will install the template if it is not already present
```
sudo qubesctl state.apply gub.clone
```

## Package installation
```
sudo qubesctl --skip-dom0 --targets=template-gub,template-gub-dvm state.apply gub.install_repo
sudo qubesctl --skip-dom0 --targets=template-gub state.apply gub.install
sudo qubesctl --skip-dom0 --targets=template-gub-dvm state.apply gub.install_dvm

```
These states use `pkg.installed` to install first the qubes-contrib repo and then the split-browser and split-browser-disp packages in the templates.
Note the use of `pillar.get` to check if a caching proxy is present, and the necessary changes to repository defintions are made using `file.replace` within a jinja command structure.

## Qube creation
`create.sls` is a standard way of creating `bookmarks` and `dvm-gub` - qvm.present is used to create the qubes.
```
sudo qubesctl state.apply gub.create
```

## Apply Firofox config and policy to other templates
```
sudo qubesctl --skip-dom0 --targets=debian-12-firefox state.apply gub.add_firefox_configs
```
