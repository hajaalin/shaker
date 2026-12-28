# vim: set syntax=yaml ts=2 sw=2 sts=2 et :
#
#
#

{% if salt['pillar.get']('update_proxy:caching') %}
{% set proxy = 'cacher' %}
{% endif %}

{% if grains['nodename'] != 'dom0' %}
{% if grains['os_family']|lower == 'debian' %}
{% if grains['nodename']|lower != 'host' %}
{% if proxy  == 'cacher' %}
{% for repo in salt['file.find']('/etc/apt/sources.list.d/', name='*list') %}
{{ repo }}_baseurl:
  file.replace:
    - name: {{ repo }}
    - pattern: 'https://'
    - repl: 'http://HTTPS///'
    - flags: [ 'IGNORECASE', 'MULTILINE' ]
    - backup: False

{% endfor %}

/etc/apt/sources.list:
  file.replace:
    - name: /etc/apt/sources.list
    - pattern: 'https:'
    - repl: 'http://HTTPS/'
    - flags: [ 'IGNORECASE', 'MULTILINE' ]
    - backup: False

{% endif %}

pkg_installed:
  pkg.installed:
    - refresh: True
    - pkgs:
      - qubes-split-browser

/etc/split-browser/prefs/50-user.js:
  file.managed:
    - source:
      - salt://gub/user_128.0.js
    - user: root
    - group: root
    - makedirs: True

remove_non_prefs_lines:
  cmd.run:
    - name: sed -i '/user_pref/!d' /etc/split-browser/prefs/50-user.js

remove_commented_prefs:
  cmd.run:
    - name: sed -i '/\/\/ user_pref/d' /etc/split-browser/prefs/50-user.js

prepend_comment:
  file.prepend:
    - name: /etc/split-browser/prefs/50-user.js
    - text: '// IMPORTANT: Start your code on the 2nd line'

replace_collection_name:
  file.replace:
    - name: /etc/split-browser/prefs/50-user.js
    - pattern: 'user_pref'
    - repl: 'pref'

/usr/share/firefox-esr/browser/defaults/preferences/autoconfig.js:
  file.managed:
    - user: root
    - group: root
    - makedirs: True

prepend_autoconfig:
  file.prepend:
    - name: /usr/share/firefox-esr/browser/defaults/preferences/autoconfig.js
    - text:
        - 'pref("general.config.filename", "50-user.js");'
        - 'pref("general.config.obscure_value", 0);'

/usr/lib/firefox-esr/distribution/policies.json:
  file.managed:
    - source:
      - salt://gub/policies_minimal.json
    - user: root
    - group: root
    - makedirs: True



{% endif %}
{% endif %}
{% endif %}
