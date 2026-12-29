---
layout: page
title: Publications & Talks
icon: fas fa-file-alt
header: publications.jpg
order: 2
# The list comes from _data/works.yml.
---

{% assign groups = "journal:Journal articles,conference:Conference papers,preprint:Preprints,thesis:Theses,talk:Talks,poster:Posters" | split: "," %}
{% for g in groups %}
{% assign kv = g | split: ":" %}
{% assign works = site.data.works | where: "type", kv[0] | sort: "date" | reverse %}
{% if works.size > 0 %}
<h2 id="{{ kv[0] }}">{{ kv[1] }}</h2>
{% assign pending = works | where_exp: "w", "w.status" %}
{% if pending.size > 0 %}
<ul class="work-list">
{% for w in pending %}{% include work-item.html work=w %}{% endfor %}
</ul>
{% endif %}
{% assign years = works | where_exp: "w", "w.status == nil" | group_by_exp: "w", "w.date | date: '%Y'" %}
{% for y in years %}
<h3 class="work-year" id="{{ kv[0] }}-{{ y.name }}">{{ y.name }}</h3>
<ul class="work-list">
{% for w in y.items %}{% include work-item.html work=w %}{% endfor %}
</ul>
{% endfor %}
{% endif %}
{% endfor %}
