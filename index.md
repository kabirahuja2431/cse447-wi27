---
layout: home
title: Natural Language Processing
nav_exclude: true
toc: true
seo:
  type: Course
  name: Natural Language Processing
---

# {{ site.tagline }}
{: .fs-7 .fw-350 }

**Lectures** · Mondays, Wednesdays, and Fridays, 3:30–4:20 p.m. in CSE2 G20
{: .fs-5 }

**Final exam** · Thursday, March 18, 2:30–4:20 p.m. in CSE2 G20
{: .fs-5 }

All times are Pacific.

## Announcements

<div class="announcement" markdown="1">
The first lecture is Monday, January 4. The first in-class quiz is Friday, January 8 and covers the [syllabus](#syllabus).
</div>

## Course staff

Office hours will be announced once the schedule is finalized.

### Instructors

{% assign instructors = site.staffers | where: 'role', 'Instructor' %}
{% for staffer in instructors %}
{{ staffer }}
{% endfor %}

### Teaching assistants

{% assign teaching_assistants = site.staffers | where: 'role', 'Teaching Assistant' %}
{% for staffer in teaching_assistants %}
{{ staffer }}
{% endfor %}

## Syllabus

This course covers how to build and evaluate systems that process natural language. In the first half, we cover text classification, generative models, language models, tokenization, and embeddings. In the second half, we cover sequence models, attention, Transformers, and how large language models are developed and evaluated.

**Prerequisites.** CSE 312 and CSE 332. The catalog recommends MATH 208 for [CSE 447](https://www.washington.edu/students/crscat/cse.html#cse447) and MATH 308 for [CSE M 547](https://www.washington.edu/students/crscat/csem.html#csem547). We strongly recommend prior machine learning experience or taking CSE 446 concurrently. The assignments use Python. Familiarity with statistics, probability, and linear algebra is helpful.

### Grading

| Component | Weight | Details |
|:----------|-------:|:--------|
| Homework projects | 50% | Three assignments, worth 15%, 15%, and 20% |
| In-class quizzes | 16% | Nine quizzes worth 2% each, with the lowest score dropped |
| Final exam | 34% | Cumulative, closed book |
| Extra credit | Up to 6 percentage points | Homework bonus questions and participation on Ed |

### Homework

- **HW0 (optional)** reviews Python and introduces PyTorch.
- **HW1** covers text classification and n-gram language models.
- **HW2** covers neural text classification and neural language modeling.
- **HW3** covers fine-tuning and prompting pretrained language models.

Submit assignments through Gradescope. Programming assignments include an autograded component and a write-up.

You have **five late days** for the quarter and may use up to **three per assignment**. Weekends and holidays count. Work submitted beyond the available late days receives a zero. Contact the instructors if you have extenuating circumstances.

You may discuss homework with classmates and use AI tools. Write your own write-up, cite everyone you collaborated with, and cite any AI tools you used as collaborators. You are responsible for everything you submit.

### Quizzes and final exam

Quizzes are in person and closed book. They take about ten minutes at the beginning or end of Friday lectures in weeks 1–9. The first quiz covers the syllabus. The remaining quizzes cover material from that week’s lectures.

The final exam is closed book and covers the full quarter. It draws on quizzes, homework, readings, and lectures. Email the instructors in advance if you know you will miss a quiz or the final. If an unexpected illness or emergency keeps you from attending, contact the instructors as soon as you can. Contact us early to arrange Disability Resources for Students (DRS) accommodations.

### Extra credit

Earn extra credit through homework bonus questions or by contributing to Ed discussions. Helpful answers, thoughtful questions, and substantive replies count. When helping classmates, share hints and references and keep solution details private.

## Calendar

The schedule is subject to change.

<table>
  <thead>
    <tr>
      <th scope="col">Week</th>
      <th scope="col">Lecture</th>
      <th scope="col">Date</th>
      <th scope="col">Topic</th>
      <th scope="col">Readings</th>
      <th scope="col">Quiz</th>
      <th scope="col">Homework</th>
    </tr>
  </thead>
  {% for week in site.data.calendar %}
  <tbody>
    {% for day in week.days %}
    <tr>
      {% if forloop.first %}
      <th scope="rowgroup" rowspan="{{ week.days | size }}">{{ week.week }}</th>
      {% endif %}
      <td>{{ day.lecture }}</td>
      <td>{{ day.date }}</td>
      <td class="cal-content">
        {{ day.topics | escape }}
        {% if day.slides %}
          <br><a href="{{ day.slides | relative_url }}" class="cal-content-link">Slides</a>
        {% endif %}
      </td>
      <td class="cal-content">
        {% for reading in day.readings %}
          <a href="{{ reading.link }}" class="cal-content-link">{{ reading.title | escape }}</a>{% unless forloop.last %}<br>{% endunless %}
        {% endfor %}
      </td>
      <td class="cal-content">{{ day.quiz | escape }}</td>
      <td class="cal-content">{{ day.homework | escape }}</td>
    </tr>
    {% endfor %}
  </tbody>
  {% endfor %}
</table>

## Resources

- **Canvas** for course grades.
- **Ed Discussion** for course questions and discussion.
- **Gradescope** for submitting homework.
- **Textbook** · [Speech and Language Processing (3rd ed. draft)](https://web.stanford.edu/~jurafsky/slp3/) by Dan Jurafsky and James H. Martin. Lecture-specific readings will appear in the calendar.

Course links for Canvas, Ed Discussion, and Gradescope will be posted here when available.

## Student support

If you need support, the [UW Counseling Center](https://www.washington.edu/counseling/) provides confidential mental health services. To discuss course accommodations, contact the instructors or [Disability Resources for Students](https://depts.washington.edu/uwdrs/).
