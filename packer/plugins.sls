# vim: set syntax=yaml ts=2 sw=2 sts=2 et :
#
# Build the ARM image plugin and install it for the normal user.
# Apply this to the qube (dev-packer), not to the template.

{% set version = '0.2.8' %}
{% set commit = 'e1ace42451b208497fa4cc5c26084408a1f1269a' %}
{% set home = '/home/user' %}
{% set src = home ~ '/packer-plugin-arm-image-' ~ version %}
{% set module = 'github.com/solo-io/packer-plugin-arm-image' %}
{% set plugins = home ~ '/.config/packer/plugins/github.com/solo-io/arm-image' %}

{% if grains['nodename'] != 'dom0' %}

arm_image_source:
  cmd.run:
    - name: git clone --quiet --depth 1 --branch v{{ version }} https://{{ module }}.git {{ src }}
    - runas: user
    - creates: {{ src }}/go.mod

# Stop if the tag no longer points to the expected commit
arm_image_verify:
  cmd.run:
    - name: test "$(git -C {{ src }} rev-parse HEAD)" = {{ commit }}
    - runas: user
    - unless: test "$(git -C {{ src }} rev-parse HEAD)" = {{ commit }}
    - require:
      - cmd: arm_image_source

# The Go dependencies are included in the repository
arm_image_build:
  cmd.run:
    - name: >-
        go build -mod=vendor -trimpath
        -ldflags "-s -w
        -X {{ module }}/version.Version={{ version }}
        -X {{ module }}/version.VersionPrerelease="
        -o packer-plugin-arm-image .
    - cwd: {{ src }}
    - runas: user
    - env:
      - HOME: {{ home }}
      - GOTOOLCHAIN: local
    - creates: {{ src }}/packer-plugin-arm-image
    - require:
      - cmd: arm_image_verify

arm_image_install:
  cmd.run:
    - name: packer plugins install --path {{ src }}/packer-plugin-arm-image github.com/solo-io/arm-image
    - runas: user
    - env:
      - HOME: {{ home }}
      - CHECKPOINT_DISABLE: '1'
    - unless: ls {{ plugins }}/packer-plugin-arm-image_v{{ version }}_*_SHA256SUM
    - require:
      - cmd: arm_image_build

{% endif %}
