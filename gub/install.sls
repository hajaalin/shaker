# vim: set syntax=yaml ts=2 sw=2 sts=2 et :
#
# Template for the persistent qube (bookmarks).

{% if grains['nodename'] != 'dom0' and grains['os_family']|lower == 'debian' %}

include:
  - gub.repo

gub_packages:
  pkg.installed:
    - refresh: True
    - pkgs:
      - qubes-split-browser
    - require:
      - sls: gub.repo

# Split Browser sends these preferences to the disposable at startup
gub_prefs:
  file.managed:
    - name: /etc/split-browser/prefs/50-user.js
    - source: salt://gub/firefox.cfg
    - user: root
    - group: root
    - mode: 644
    - require:
      - pkg: gub_packages

{% endif %}
