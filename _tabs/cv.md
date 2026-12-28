---
layout: page
title: CV
icon: fas fa-id-card
order: 3
# The content comes from _data/cv.yml and _data/profile.yml.
---

{% assign cv = site.data.cv %}
{% assign p = site.data.profile %}

<p><strong>{{ p.name }}</strong><br>{{ p.role }}<br>{{ p.lab }}, {{ p.institution }}</p>

{% include profile-links.html %}

{% if cv.pdf %}<p><a class="cv-download" href="{{ cv.pdf | relative_url }}"><i class="fas fa-download fa-fw"></i> Download PDF</a></p>{% else %}{% include fill-in.html text="add a PDF version and set its path in _data/cv.yml." %}{% endif %}

{% if cv.interests %}<h2 id="interests">Research interests</h2>
<p>{{ cv.interests | join: " · " }}</p>{% endif %}

<h2 id="education">Education</h2>
<ul class="cv-list">
{% for e in cv.education %}
<li><span class="cv-period">{% if e.period %}{{ e.period }}{% else %}{% include fill-in.html inline=true text="Years" %}{% endif %}</span><span><strong>{{ e.degree }}</strong><br>{% if e.institution %}{{ e.institution }}{% else %}{% include fill-in.html inline=true text="University" %}{% endif %}</span></li>
{% endfor %}
</ul>

{% if cv.teaching %}
<h2 id="teaching">Teaching</h2>
<ul class="cv-list">
{% for e in cv.teaching %}
<li><span class="cv-period">{{ e.period }}</span><span><strong>{{ e.title }}</strong><br>{{ e.institution }}</span></li>
{% endfor %}
</ul>
{% endif %}

<h2 id="awards">Scholarships and awards</h2>
<ul class="cv-list">
{% for a in cv.awards %}
<li><span class="cv-period">{% if a.period %}{{ a.period }}{% else %}{% include fill-in.html inline=true text="Years" %}{% endif %}</span><span>{{ a.title }}</span></li>
{% endfor %}
</ul>

<h2 id="skills">Skills</h2>
{% if cv.skills %}
<ul class="cv-list">
{% for s in cv.skills %}
<li><span class="cv-period">{{ s.group }}</span><span>{{ s.items }}</span></li>
{% endfor %}
</ul>
{% else %}{% include fill-in.html text="list programming, simulation tools and languages." %}{% endif %}
