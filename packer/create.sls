qvm-present-packer:
  qvm.present:
    - name: dev-packer
    - class: AppVM
    - template: debian-13-packer
    - label: green

qvm-prefs-packer:
  qvm.prefs:
    - name: dev-packer
    - memory: 400
    - maxmem: 4000
    - vcpus: 2
