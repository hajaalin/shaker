{% set base = 'debian-13-xfce' %}

packer_precursor:
  qvm.template_installed:
    - name: {{ base }}

packer_clone:
  qvm.clone:
    - name: debian-13-packer
    - source: {{ base }}
    - require:
      - qvm: packer_precursor
