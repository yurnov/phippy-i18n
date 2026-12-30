# Ukrainian glossary — term decisions

This glossary records how technical terms were rendered in the Ukrainian translation of
*The Illustrated Children's Guide to Kubernetes*
(`books/childrens-guide-to-kubernetes/uk.md`).

Ukrainian equivalents were taken primarily from the material written by the Ukrainian
Kubernetes documentation team: their own translation style guide and the Ukrainian glossary
under `kubernetes/website`. Names and terms that the Ukrainian technical community commonly
uses in English were not force-translated. Where doubt remained, the wording already present
in the Ukrainian documentation was used to settle it.

## Research basis

- **`kubernetes.io/uk/docs/` is now almost fully translated.** When these terms were first
  chosen, only the landing pages and the glossary existed; the concept pages for Pods, Services,
  Namespaces, Volumes, Labels and ReplicaSets were added from 2026-10-31. The terms below were
  checked again on 2026-12-30 against `content/uk/docs` at `1269222d`. "Current pages" means
  those 629 files, without the contributor guide, and the counts skip code and comments.
- The `kubernetes-i18n-ukrainian/website` fork some sources reference is a tracking fork with no
  `content/uk` of its own.
- **Main sources:** the Ukrainian glossary under
  `kubernetes/website` (`content/uk/docs/reference/glossary/*.md`, live at
  `kubernetes.io/uk/docs/reference/glossary/`) and the Ukrainian contributors' own style
  guide: **`kubernetes.io/uk/docs/contribute/localization_uk/`** ("Рекомендації з перекладу
  українською мовою"), which includes an explicit rule for how Kubernetes object names are
  handled and a term dictionary. This is the single strongest source used below — cited as
  *loc_uk* — because it is written by the Ukrainian K8s docs team specifically to fix this
  question. Current pages do not always follow it; where they differ, the row says so.
- **CNCF Cloud Native Glossary (`glossary.cncf.io` / `github.com/cncf/glossary`) has no
  Ukrainian localization.** `content/` in that repo lists `bn de en es fr hi it ja ko pt-br
  ru tr ur vi zh-cn zh-tw` — no `uk`. Not used as a source for that reason (and Russian was
  deliberately not used as a substitute).

## Core rule (from loc_uk)

> Назви об'єктів Kubernetes залишаємо без перекладу і пишемо з великої літери: Service, Pod,
> Deployment, Volume, Namespace, за винятком терміна node (вузол). Назви об'єктів Kubernetes
> вважаємо за іменники ч.р. і відмінюємо за допомогою апострофа: Pod'ів, Deployment'ами.

Kubernetes object/kind names stay in English, capitalized, treated as masculine loanwords:
consonant-ending singular gets genitive `-а` via apostrophe (`Pod'а`, `ReplicaSet'а`);
vowel-ending singular is not declined (`Service`, `Volume`, `Namespace`); plural uses the
bare English form (`Pods`, `Services`, `Volumes` — not a Ukrainianized `-и`/`-ів` ending).

The plural rule is stated explicitly in loc_uk ("У множині використовуємо англійську форму:
користуватися Services, спільні Volumes"). Current pages mostly follow it, with one large
exception: Pod is declined. `Podʼи`, `Podʼів` and the other plural forms appear 3,616 times
against 24 for bare `Pods`, while `Services` (230), `ReplicaSets` (63) and `Deployments` (61)
stay in English. The written rule is followed here for every kind, Pod included. See Open
questions.

## Term table

| English | Ukrainian | Rationale / source |
|---|---|---|
| Kubernetes | Kubernetes (unchanged, never declined) | Consistent across every fetched `kubernetes.io/uk` page (e.g. "документація Kubernetes", "у Kubernetes") — treated as an invariant brand name. |
| Pod (API kind) | Pod (declined: Pod'а gen.sg, Pod'ом instr.sg; plural Pods) | loc_uk core rule; matches `glossary/pod.md`. |
| Service (API kind) | Service (undeclined, vowel-ending; plural Services) | loc_uk dictionary: two separate entries — "Service \| Service (як об'єкт Kubernetes)" vs "service \| сервіс (як службова програма)". **Service** is used when naming the object itself (p17: "Service повідомляє…", "порти Service"). |
| service (generic/common noun) | сервіс | loc_uk dictionary, same entry as above; also matches "виявлення сервісу" in the same dictionary. Used for "what services your application provides" (p17). |
| service discovery | виявлення сервісу | loc_uk dictionary, exact entry, in the singular. Current pages use the plural "виявлення сервісів" (14 times; the singular does not occur outside loc_uk). See Open questions. |
| ReplicaSet | ReplicaSet (plural ReplicaSets) | Not in loc_uk's dictionary table by name, but covered by the general object-name rule, and `glossary/replica-set.md` keeps it in English. The English source book already capitalizes "ReplicaSets" as a proper term (p14–15), so no change of register was needed. The genitive on p15 is left undeclined — see Open questions. |
| replica | репліка (note pages and p16), копія (p20) | loc_uk dictionary has "replica \| репліка", kept in the notes and glossed there as «копія Pod'а»; `glossary/replica.md` explains it the same way ("копії обʼєктів Pod"). On p16, «репліка» preserves the link to ReplicaSets on p15; on p20, «копія» renders the English "replicated pod". «Репліка» also means a line of dialogue in general Ukrainian. |
| Namespace (API kind) | простір імен (translated, lowercase) | **Deviates from loc_uk's literal object-name rule**, which lists Namespace among the untranslated kinds. Current pages translate it: "простір імен" in all its forms appears 1,248 times against 37 for "Namespace". `glossary/namespace.md` keeps the English title with `aka: Простір імен`. It also reads far better aloud in a children's book than a bare "Namespace" mid-sentence. The reviewer agreed (issue #2, item 9). At its first mention, on p20, the English term follows in parentheses, since that is the word a reader will search for. |
| Volume (API kind) | Volume (undeclined, vowel-ending) | loc_uk core rule, kept as the object name. Current pages translate it as `том`: `glossary/volume.md` is titled "Том" and the concept page "Томи". See Open questions. |
| label | мітка | loc_uk dictionary, exact entry; matches `glossary/label.md`. |
| name tag (Story-page metaphor for label) | бейджик | Deliberate departure from "мітка" on Story pages only — see Adaptations below. |
| node | вузол | loc_uk dictionary, exact entry (the one explicit exception to "don't translate object names"). Not actually used in the book's running text (the word "node" never appears in `en.md`), listed for completeness. |
| cluster | кластер | Transliterated, fully naturalized, regular masculine declension (кластер, кластера…) — not treated as an "object name" requiring apostrophe declension. Used at p21 ("частин кластера") for "the cluster". Confirmed usage throughout `kubernetes.io/uk` (e.g. `glossary/cluster.md` title "Кластер"). |
| container | контейнер | Transliterated, fully naturalized, regular declension — confirmed via `glossary/container.md` ("Контейнери відокремлюють застосунки…"), used throughout `concepts/overview/_index.md`. |
| app / application (generic, technical register) | застосунок | loc_uk dictionary, exact entry; the established Ukrainian K8s-docs term (not "додаток", which reads as "mobile app" in general Ukrainian usage). Used on Note pages. |
| app / application (Phippy herself, Story register) | програма | **Deliberate deviation from "застосунок" on Story pages.** "Застосунок" is grammatically masculine; Phippy is *she* throughout the original. Rather than fight Ukrainian gender agreement sentence by sentence, Story pages use "програма" (grammatically feminine), which lets "вона" (she) agree naturally everywhere Phippy is described. Note pages, which never personify the app, use "застосунок" as normal. See Adaptations below. |
| hosting provider | хостинг-провайдер | Not a Kubernetes term — general Ukrainian tech vocabulary. Standard, widely used compound loanword, regular masculine declension. |
| filesystem | файлова система | Confirmed via `concepts/overview/_index.md` ("власну файлову систему"). |
| web server | вебсервер | Written as one word under Ukrainian Orthography (2026), § 35, part 6(2), which joins compounds with the loan prefix `веб-`. Not a Kubernetes-specific term, so no docs precedent needed. |
| environment | середовище | Standard, unambiguous; matches `glossary` usage of "середовище" for "environment" throughout `kubernetes.io/uk`. (Not evidence from control-plane contexts: `control plane` is `Панель управління` there, and the term does not appear in this book at all.) |
| load balancing | балансування навантаження | Confirmed via `concepts/overview/_index.md`: "балансування навантаження". |
| scheduling (p7 note) | «визначати, де запускати контейнери» (bullet), «вибір місця запуску контейнерів» (caption) | Says what happens to a container instead of naming the term. Current pages use «планування» (`kube-scheduler.md`), and loc_uk has only the verb "schedule → розподіляти (Pod'и по вузлах)". |
| distribution (p7 note) | розподіл контейнерів між машинами | Rendered descriptively as distributing containers across machines, keeping the original's separate mentions of scheduling and distribution. «Розповсюдження» reads as distributing information. |
| storage backend | система зберігання даних | "система зберігання" is used on current pages (20 times), next to "бекенд сховища" (12 times), which reads as an awkward doubled loanword in a children's book. |
| production (p9 note) | робоче середовище | loc_uk dictionary has "production \| прод" (community slang), too casual for a neutral register. «Продакшн-середовище» was the earlier choice; «робоче середовище» says the same in plain Ukrainian, with a short gloss for a child on p9. Current pages use «промислове середовище» or «промислове оточення». |
| replication controller (p15, p16) | контролер реплікації | Translated descriptively because the original writes it in lowercase inside the story. `ReplicationController` is a real API kind, superseded by ReplicaSet; a bullet added on p15 says so, because p16 uses the older term right after ReplicaSet is introduced. The lowercase form also occurs on current pages, and "контролер" is in the loc_uk dictionary. |
| rolling deploys / rolling deployments (p15) | послідовні оновлення | loc_uk dictionary: "rolling update \| послідовне оновлення". Current pages mostly say "поетапне оновлення" (65 times against 3). See Open questions. |
| pod template (p15) | шаблон Pod'а | Matches current pages ("шаблон Podʼа"). |
| label selector (p17) | селектор міток | Matches current pages ("селектор міток"). |
| overlay network (p13) | оверлейна мережа | Matches current pages ("оверлейна мережа"). |
| block storage (p19) | блочне сховище | Current pages prefer "блоковий" («блоковий пристрій», «блоковий том»), but the exact phrase "блочне сховище" occurs once too. See Open questions. |
| project (Kubernetes project) | проєкт | Modern Ukrainian orthography (2019 reform) spelling, used consistently instead of the older "проект". |

## Character names

| Character | Ukrainian | Rationale |
|---|---|---|
| Phippy | Фіппі | Standard practical transliteration (Ph→Ф, y→і). Treated as an indeclinable feminine name ending in -і (same pattern as other foreign feminine names ending in -і, e.g. Барбі) — sidesteps needing to invent case endings for a name with no natural Ukrainian declension class. No existing Ukrainian CNCF/community material was found using any form (searched; nothing turned up), so this is a fresh decision. |
| Goldie | Ґолді | `Ґолді` is the spelling chosen for this character. § 122(3) of the orthography permits both `г` and `ґ` when rendering /g/ in foreign personal names, so neither is required. Indeclinable feminine, same class as Фіппі. No existing precedent found. |
| Captain Kube | капітан Кюб | "Captain" → "капітан" (standard, matches the ship/captain metaphor exactly). "Kube" is pronounced /kjuːb/ in English (echoing "cube"); transliterated as "Кюб" rather than "Куб" to preserve that pronunciation — "кю" needs no apostrophe in Ukrainian orthography (unlike after б/п/в/м/ф/р), so this is written plain, like "кювет". Declines as a regular masculine noun (Кюба, Кюбу, Кюбом). Lowercase "капітан" mid-sentence per Ukrainian convention for a rank/title before a name (unlike English, which capitalizes "Captain" as part of the honorific). |
| The whale | кит | Untranslated common noun — "кит" is grammatically masculine in Ukrainian, which conveniently matches the character being male ("he") with no extra work needed. |

## Deliberate adaptations (not literal translation)

- **"Genetics and sheep" (p14) setting up cloning.** Kept as a direct translation
  ("генетикою та вівцями") rather than adapted. Recognizing the allusion to Dolly the sheep
  adds a joke, but it is not needed to follow Phippy asking to be cloned, so the line works
  either way and no localization was added.
- **"Kubernetes is Greek for helmsman/ship's captain," and *Cybernetic*/*Gubernatorial*
  deriving from it (p9).** This etymological joke survives translation intact, because
  Ukrainian borrowed the same Greek root (κυβερνάω) into "кібернетика" and "губернатор" just
  as English did into "cybernetic" and "gubernatorial" — no adaptation required, just an
  accurate translation. "Керманич" is also the word `kubernetes.io/uk/docs/concepts/overview/`
  uses for the Greek origin of the name; "капітан корабля" is added to keep this book's
  "ship's captain" framing.
  English is kept in parentheses after both derived words — "«кібернетика» (Cybernetic)" —
  because the pun is about the *English* words sharing a root with "Kubernetes"; the
  parenthetical keeps that visible for a reader who wouldn't otherwise see the connection.
- **"Name tag" → "бейджик" on Story pages, but "мітка" on the Note page (p10/p11).**
  The technical term for a Kubernetes label is settled as "мітка" (see table above), but that
  word reads as "sticker/tag" in a cold, technical sense — wrong warmth for a captain
  literally handing a child a badge. Story page uses "бейджик" (name badge, warm, concrete,
  the object a child would recognize); the Note page translates "labels" as "мітки" per the
  glossary term but explicitly calls back to the story's word — "Kubernetes використовує
  мітки як «бейджики»" — so the two pages still visibly connect for the reader, matching how
  the English original puns "labels" against "nametags".
  "Volume" (p18/p19) has no such pair: the reviewer advised against a new metaphor that the
  illustration may not support (issue #2, item 11).
- **"App" grammatical gender (Phippy).** See the "app / application" row above — Story pages
  use "програма" (feminine) specifically so "she" agrees naturally; Note pages use the
  standard "застосунок" (masculine) since they never personify the app. This is the single
  biggest structural translation decision in the book and should be the first thing a
  reviewer checks for consistency.
- **Apostrophe glyph.** The plain ASCII apostrophe `'` is used throughout (for both native
  Ukrainian orthographic apostrophes like "об'єктів" and for the Kubernetes
  loanword-declension apostrophes like "Pod'а"), matching `loc_uk`. Current pages use the
  Unicode modifier letter apostrophe `ʼ` (U+02BC) instead; it appears here only when quoting
  them.
- **Added explanations (p9, p15, p17, p20).** A few short glosses are not in the English: what
  a working environment is (p9), what a replica is and how the replication controller relates to
  ReplicaSet (p15), what service discovery gives an application (p17), and the English word
  "Namespace" (p20). They are listed in `NOTICE.md`.
- **"Boat" vs "ship" (p8, p22).** The English text uses "ship" and "boat" somewhat
  interchangeably for the same vessel (e.g. p8: "a gigantic ship... it looked like one huge
  boat"). A literal "човен" for "boat" reads as a small rowboat in Ukrainian, undercutting
  "gigantic" — "корабель"/"судно" were used as the Ukrainian stylistic pair instead, keeping
  the vessel's scale consistent throughout rather than the English's word choice.

## Open questions

The glossary and the book text were reviewed by Vitalii Bondar, a native speaker (issue #2,
PR #3). What is left are decisions for this edition. In most of them the written rule or
dictionary (loc_uk) and current pages disagree.

1. **Plural of Pod: `Pods` or `Pod'и`.** loc_uk asks for `Pods`; current pages decline Pod and
   leave the other kinds in English. The reviewer finds `Pod'и` better read aloud. The book uses
   `Pods` everywhere, so it is consistent either way.
2. **`Volume` or `том`.** loc_uk keeps `Volume`; current pages use `том`. For Namespace this
   glossary sided with the pages, so keeping `Volume` needs its own reason.
3. **Genitive of ReplicaSet (p15, "попередник ReplicaSet").** By the core rule it would be
   `ReplicaSet'а`; current pages never decline it.
4. **Service discovery (p17): "виявлення сервісу" or "виявлення сервісів".**
5. **Rolling deploys (p15): "послідовні" or "поетапні оновлення".**
6. **Block storage (p19): "блочне" or "блокове сховище".**
