# vim: set syntax=yaml ts=2 sw=2 sts=2 et :
#
#
#

{% if grains['nodename'] != 'dom0' %}
{% if grains['nodename']|lower != 'host' %}

{% if grains['os_family']|lower == 'debian' %}
{% set config = '/usr/lib/firefox-esr/firefox.cfg' %}
{% set autoconfig = '/usr/share/firefox-esr/browser/defaults/preferences/autoconfig.js' %}
{% set policies = '/usr/lib/firefox-esr/distribution/policies.json' %}
{% endif %}

{% if grains['os_family']|lower == 'redhat' %}
{% set config = '/usr/lib64/firefox/firefox.cfg' %}
{% set autoconfig = '/usr/lib64/firefox/defaults/pref/autoconfig.js' %}
{% set policies = '/usr/lib64/firefox/distribution/policies.json' %}
{% endif %}

{{ config }}:
  file.managed:
    - source:
      - salt://gub/user_128.0.js
    - user: root
    - group: root
    - makedirs: True

remove_non_prefs_lines:
  cmd.run:
    - name: sed -i '/user_pref/!d' {{ config }}

remove_commented_prefs:
  cmd.run:
    - name: sed -i '/\/\/ user_pref/d' {{ config }}

prepend_comment:
  file.prepend:
    - name: {{ config }}
    - text: '// IMPORTANT: Start your code on the 2nd line'

replace_collection_name:
  file.replace:
    - name: {{ config }}
    - pattern: 'user_pref'
    - repl: 'pref'

{{ autoconfig }}:
  file.managed:
    - user: root
    - group: root
    - makedirs: True

prepend_autoconfig:
  file.prepend:
    - name: {{ autoconfig }}
    - text:
        - 'pref("general.config.filename", "firefox.cfg");'
        - 'pref("general.config.obscure_value", 0);'

{{ policies }}:
  file.managed:
    - source:
      - salt://gub/policies_minimal.json
    - user: root
    - group: root
    - makedirs: True



{% endif %}
{% endif %}
