# vim: set syntax=yaml ts=2 sw=2 sts=2 et :
#
# Enable the qubes-contrib repository. Included by install.sls and
# install_dvm.sls, so there is no need to apply it separately.

{% set sources = '/etc/apt/sources.list /etc/apt/sources.list.d' %}

{% macro use_cacher(id) %}
{% if salt['pillar.get']('update_proxy:caching') %}
{{ id }}:
  cmd.run:
    - name: grep -rslZ 'https://' {{ sources }} | xargs -0 -r sed -i 's|https://|http://HTTPS///|g'
    - onlyif: grep -rsq 'https://' {{ sources }}
{% endif %}
{% endmacro %}

{% if grains['nodename'] != 'dom0' and grains['os_family']|lower == 'debian' %}

{{ use_cacher('gub_cacher_base') }}

gub_contrib_repo:
  pkg.installed:
    - refresh: True
    - pkgs:
      - qubes-repo-contrib

# Again, for the file that qubes-repo-contrib just added
{{ use_cacher('gub_cacher_contrib') }}

{% endif %}
