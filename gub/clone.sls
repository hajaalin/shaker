precursor:
  qvm.template_installed:
    - name: debian-12

clone_template:
  qvm.clone:
    - name: template-gub
    - source: debian-12

clone_template_dvm:
  qvm.clone:
    - name: template-gub-dvm
    - source: debian-12
