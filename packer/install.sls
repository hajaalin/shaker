# vim: set syntax=yaml ts=2 sw=2 sts=2 et :
#
# Packer and the tools needed to build and run the ARM image plugin.

{% if grains['nodename'] != 'dom0' and grains['os_family']|lower == 'debian' %}

{% if salt['pillar.get']('update_proxy:caching') %}
{% set sources = '/etc/apt/sources.list /etc/apt/sources.list.d' %}
packer_use_cacher:
  cmd.run:
    - name: grep -rslZ 'https://' {{ sources }} | xargs -0 -r sed -i 's|https://|http://HTTPS///|g'
    - onlyif: grep -rsq 'https://' {{ sources }}
{% endif %}

packer_requirements:
  pkg.installed:
    - refresh: True
    - pkgs:
      - qubes-core-agent-networking
      - qubes-core-agent-passwordless-root
      - ca-certificates
      - e2fsprogs
      - emacs
      - git
      - golang
      - libnotify-bin
      - qemu-user-static
      - wget
      - xz-utils

packer_keyring:
  file.managed:
    - name: /usr/share/keyrings/hashicorp-archive-keyring.gpg
    - source: salt://packer/hashicorp.gpg
    - user: root
    - group: root
    - mode: 644

packer_repo:
  file.managed:
    - name: /etc/apt/sources.list.d/hashicorp.list
    - source: salt://packer/hashicorp.list
    - template: jinja
    - user: root
    - group: root
    - mode: 644
    - require:
      - file: packer_keyring

packer_installed:
  pkg.installed:
    - refresh: True
    - pkgs:
      - packer
    - require:
      - file: packer_repo

{% endif %}
