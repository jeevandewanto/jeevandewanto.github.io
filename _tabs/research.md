---
layout: page
title: Research
icon: fas fa-flask
order: 1
# Each topic is a file in _research/. Add, rename or delete files there.
---

{% assign topics = site.research | sort: 'order' %}
{% for t in topics %}
<section class="topic">
<h2 id="{{ t.slug }}">{{ t.title }}</h2>
{{ t.content }}
</section>
{% endfor %}
