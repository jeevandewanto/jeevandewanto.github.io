---
layout: page
title: Research
icon: fas fa-flask
header: research.jpg
order: 1
# Each topic is a file in _research/. Add, rename or delete files there.
---

{% assign topics = site.research | sort: 'order' %}
{% for t in topics %}
<section class="topic">
<h2 id="{{ t.slug }}">{{ t.title }}</h2>
{{ t.content }}
{% assign related = site.data.works | where: "topic", t.slug | sort: "date" | reverse %}
{% if related.size > 0 %}
<h3 id="{{ t.slug }}-work">Related work</h3>
<ul class="work-list">
{% for w in related %}{% include work-item.html work=w show_type=true %}{% endfor %}
</ul>
{% endif %}
</section>
{% endfor %}
