packer_precursor:
  qvm.template_installed:
    - name: debian-12

packer_clone:
  qvm.clone:
    - name: debian-12-packer
    - source: debian-12
