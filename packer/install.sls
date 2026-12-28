# vim: set syntax=yaml ts=2 sw=2 sts=2 et :
#
#
#

{% if salt['pillar.get']('update_proxy:caching') %}
{% set proxy = 'cacher' %}
{% endif %}

{% if grains['nodename'] != 'dom0' %}
{% if grains['os_family']|lower == 'debian' %}
{% if grains['nodename']|lower != 'host' %}
{% if proxy  == 'cacher' %}
{% for repo in salt['file.find']('/etc/apt/sources.list.d/', name='*list') %}
{{ repo }}_baseurl:
  file.replace:
    - name: {{ repo }}
    - pattern: 'https://'
    - repl: 'http://HTTPS///'
    - flags: [ 'IGNORECASE', 'MULTILINE' ]
    - backup: False

{% endfor %}

/etc/apt/sources.list:
  file.replace:
    - name: /etc/apt/sources.list
    - pattern: 'https:'
    - repl: 'http://HTTPS/'
    - flags: [ 'IGNORECASE', 'MULTILINE' ]
    - backup: False

{% endif %}

requirements_installed:
  pkg.installed:
    - refresh: True
    - pkgs:
      - qubes-core-agent-networking
      - qubes-core-agent-passwordless-root
      - e2fsprogs
      - emacs
      - git
      - golang
      - libnotify-bin
      - lsb-release
      - qemu-user-static
      - wget
      - xz-utils

/etc/apt/sources.list.d/hashicorp.list:
  file.managed:
    - source:
      - salt://packer/hashicorp.list
    - user: root
    - group: root
    - makedirs: True

/etc/apt/trusted.gpg.d/hashicorp-archive-keyring.gpg:
  file.absent
    
/usr/share/keyrings/hashicorp-archive-keyring.gpg:
  file.managed:
    - source:
      - salt://packer/hashicorp.gpg
    - user: root
    - group: root
    - makedirs: True

{% if proxy == 'cacher' %}
use_cacher_packer:
  file.replace:
    - name: /etc/apt/sources.list.d/hashicorp.list
    - pattern: 'https:'
    - repl: 'http://HTTPS/'
    - flags: [ 'IGNORECASE', 'MULTILINE' ]
    - backup: False

{% endif %}

# latest packer doesn't work with the arm image plugin
#packer_installed:
#  pkg.installed:
#    - refresh: True
#    - pkgs:
#      - packer: 1.10.3

# remove previously installed packer
packer:
  pkg.removed


{% endif %}
{% endif %}
{% endif %}
