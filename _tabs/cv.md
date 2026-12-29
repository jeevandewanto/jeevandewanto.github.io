---
layout: page
title: CV
icon: fas fa-id-card
header: cv.jpg
order: 3
# The content comes from _data/cv.yml and _data/profile.yml.
---

{% assign cv = site.data.cv %}
{% assign p = site.data.profile %}

<p><strong>{{ p.name }}</strong><br>{{ p.role }}<br>{% if p.lab_url %}<a href="{{ p.lab_url }}">{{ p.lab }}</a>{% else %}{{ p.lab }}{% endif %}, {{ p.institution }}</p>

{% include profile-links.html %}

{% if cv.pdf %}<p><a class="cv-download" href="{{ cv.pdf | relative_url }}"><i class="fas fa-download fa-fw"></i> Download PDF</a></p>{% endif %}

<h2 id="profile">Research profile</h2>
{% for t in cv.profile %}<p>{{ t }}</p>{% endfor %}
<p><strong>Keywords:</strong> {{ cv.keywords | join: " · " }}</p>

{% for s in cv.sections %}
<h2 id="{{ s.title | slugify }}">{{ s.title }}</h2>
{% for e in s.entries %}
<div class="cv-entry">
<div class="cv-title">{{ e.title }}</div>
{% if e.place or e.period %}<div class="work-meta">{{ e.place }}{% if e.place and e.period %} · {% endif %}{{ e.period }}</div>{% endif %}
{% if e.text %}<div>{{ e.text }}</div>{% endif %}
{% if e.details %}<ul>{% for d in e.details %}<li>{{ d }}</li>{% endfor %}</ul>{% endif %}
</div>
{% endfor %}
{% endfor %}

<h2 id="publications">Publications and presentations</h2>
<p>See <a href="{{ '/publications/' | relative_url }}">Publications &amp; Talks</a>.</p>
