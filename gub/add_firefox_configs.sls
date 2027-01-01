# vim: set syntax=yaml ts=2 sw=2 sts=2 et :
#
# Configure Firefox system-wide. /etc/firefox is read by both Debian's
# firefox-esr and Fedora's firefox.

{% if grains['nodename'] != 'dom0' %}

firefox_cfg:
  file.managed:
    - name: /etc/firefox/firefox.cfg
    - source: salt://gub/firefox.cfg
    - user: root
    - group: root
    - mode: 644
    - makedirs: True

firefox_autoconfig:
  file.managed:
    - name: /etc/firefox/defaults/pref/autoconfig.js
    - source: salt://gub/autoconfig.js
    - user: root
    - group: root
    - mode: 644
    - makedirs: True

firefox_policies:
  file.managed:
    - name: /etc/firefox/policies/policies.json
    - source: salt://gub/policies_minimal.json
    - user: root
    - group: root
    - mode: 644
    - makedirs: True

# Files written by earlier versions of this state
firefox_old_files:
  file.absent:
    - names:
      - /usr/lib/firefox-esr/firefox.cfg
      - /usr/share/firefox-esr/browser/defaults/preferences/autoconfig.js
      - /usr/lib/firefox-esr/distribution/policies.json
      - /usr/lib64/firefox/firefox.cfg
      - /usr/lib64/firefox/defaults/pref/autoconfig.js
      - /usr/lib64/firefox/distribution/policies.json

{% endif %}
