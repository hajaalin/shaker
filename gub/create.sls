qvm-present-bookmarks:
  qvm.present:
    - name: app-bookmarks
    - class: AppVM
    - template: template-gub
    - label: purple

qvm-present-dvm:
  qvm.present:
    - name: dvm-surfer
    - class: AppVM
    - template: template-gub-dvm
    - label: red

qvm-prefs-bookmarks:
  qvm.prefs:
    - name: app-bookmarks
    - memory: 400
    - maxmem: 1000
    - vcpus: 1
    - netvm: ''
    - default_dispvm: dvm-surfer

qvm-prefs-surfer:
  qvm.prefs:
    - name: dvm-surfer
    - memory: 400
    - maxmem: 2000
    - vcpus: 2
    - template_for_dispvms: True
