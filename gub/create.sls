qvm-present-bookmarks:
  qvm.present:
    - name: bookmarks
    - class: AppVM
    - template: template-gub
    - label: purple

qvm-present-dvm:
  qvm.present:
    - name: dvm-gub
    - class: AppVM
    - template: template-gub-dvm
    - label: red

qvm-prefs-bookmarks:
  qvm.prefs:
    - name: bookmarks
    - memory: 400
    - maxmem: 1000
    - vcpus: 1
    - netvm: ''
    - default_dispvm: dvm-gub

qvm-prefs-dvm:
  qvm.prefs:
    - name: dvm-gub
    - memory: 400
    - maxmem: 2000
    - vcpus: 2
    - template_for_dispvms: True
