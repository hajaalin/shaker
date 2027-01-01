{% set base = 'debian-13-xfce' %}

precursor:
  qvm.template_installed:
    - name: {{ base }}

clone_template:
  qvm.clone:
    - name: template-gub
    - source: {{ base }}
    - require:
      - qvm: precursor

clone_template_dvm:
  qvm.clone:
    - name: template-gub-dvm
    - source: {{ base }}
    - require:
      - qvm: precursor
