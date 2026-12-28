# CSE 447 / 547M · Winter 2027

This Jekyll site uses the Autumn 2026 course site's Just the Class template.

## Preview

Run from this directory:

```sh
bundle install
bundle exec jekyll serve
```

Open <http://localhost:4000/courses/cse447/27wi/>. Run `bundle exec jekyll build` to generate the static site in `_site/`.

## Update course content

- Edit `index.md` for the syllabus, announcements, and resources.
- Update `_staffers/` for the teaching team and office hours.
- Update `_data/calendar.yml` for lecture topics, readings, slides, quizzes, and homework dates.

Use the Winter logistics slides and course schedule as references. Confirm office hours and student access to course resources before adding course-specific links.

## GitHub Pages preview

Pushes to `main` update the [GitHub Pages preview](https://kabirahuja2431.github.io/cse447-wi27/). The preview uses its own URL configuration and includes a `noindex` tag for search engines.

## Publish to UW

With write access to the Winter course web directory, connect to the UW network or Husky OnNet and run `./deploy.sh`. Set `UW_NETID` to override the default login. The script uploads only the generated site to `/cse/web/courses/cse447/27wi/`.
