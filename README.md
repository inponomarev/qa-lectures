# QA Lectures

Slides and examples for the QA lecture course.

* `slides/` -- lecture slide decks (AsciidoctorJ + reveal.js), one Maven module per lecture
* `slides/plan/` -- course plan (plain HTML), published as the site index; its links to the decks work only on the published site
* `examples/` -- code examples accompanying the lectures

## Build

```
cd slides && mvn verify      # slides -> slides??/target/generated-slides/index.html
                             # plan   -> plan/target/generated-plan/index.html
cd examples && mvn verify    # examples
./slides/spellcheck-ru.sh    # requires aspell with the Russian dictionary
./slides/spellcheck-en.sh    # requires aspell with the English dictionary
```
