# vim: set syntax=yaml ts=2 sw=2 sts=2 et :
#
# Template for the disposables that run Firefox.
#
# Do not apply gub.add_firefox_configs to this template. Split Browser loads
# its own autoconfig file, and the one in /etc/firefox would replace it.

{% if grains['nodename'] != 'dom0' and grains['os_family']|lower == 'debian' %}

include:
  - gub.repo

gub_disp_packages:
  pkg.installed:
    - refresh: True
    - pkgs:
      - firefox-esr
      - qubes-split-browser-disp
      - xdotool
    - require:
      - sls: gub.repo

# Use Firefox instead of Tor Browser
gub_disp_use_firefox:
  file.symlink:
    - name: /etc/split-browser-disp/22-firefox.bash
    - target: 22-firefox.bash.EXAMPLE
    - require:
      - pkg: gub_disp_packages

gub_disp_policies:
  file.managed:
    - name: /etc/firefox/policies/policies.json
    - source: salt://gub/policies_minimal.json
    - user: root
    - group: root
    - mode: 644
    - makedirs: True

{% endif %}
