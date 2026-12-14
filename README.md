# Best Tools for Tracking LLM Visibility

![license](https://img.shields.io/badge/license-MIT-green)
![shell](https://img.shields.io/badge/shell-POSIX%20sh%20and%20awk-blue)

Picking the [best tools for tracking LLM visibility](https://aiclicks.io/blog/best-tools-for-tracking-llm-visibility) is harder than the feature lists suggest. Every LLM visibility tool advertises the same four things: engine coverage, citations, sentiment and competitor tracking. The checkmarks match. What separates the best LLM visibility tools is four questions that vendors answer on different pages, or not at all.

This repo answers those questions for ten products in one CSV file, then gives you `pick.sh`, a small shell script that filters the list by the questions that matter to your team. The tools covered are AIclicks, Qwairy, Scrunch AI, Allmond, Rank Prompt, Profound, the Semrush AI Visibility Toolkit, SE Ranking, Peec AI and Cloro.dev.

1. **What does the score represent?** Some tools read the live chat window. Others call a model API. The two return different answers.
2. **How many engines does the entry plan include?** The homepage number and the cheapest plan rarely match.
3. **What is the billing unit and how often does it refresh?** Prompts, scans, credits and checks cannot be compared until you convert them.
4. **What happens after the report?** Some tools stop at a chart. Others write, publish or pitch.

```
.
├── tools.csv        10 tools, entry plan facts only
├── pick.sh          filter the dataset by the four questions
├── render.sh        tools.csv to the two tables below, with --write and --check
├── tests/run.sh     plain shell tests, no network
└── .github/workflows/checks.yml
```

## Contents

- [Quickstart](#quickstart)
- [How it works](#how-it-works)
- [Question 1: what the score represents](#question-1-what-the-score-represents)
- [Question 2: engines on the entry plan](#question-2-engines-on-the-entry-plan)
- [Question 3: billing unit and refresh](#question-3-billing-unit-and-refresh)
- [Question 4: what happens after the report](#question-4-what-happens-after-the-report)
- [Tool notes](#tool-notes)
- [Which one fits which team](#which-one-fits-which-team)
- [Options](#options)
- [Use cases](#use-cases)
- [Common errors](#common-errors)
- [FAQ](#faq)

## Quickstart

You need `sh` and `awk`. On Windows, run it from Git Bash. There is nothing to install.

```console
$ ./pick.sh --refresh daily --max-price 100
tool                           entry_price      engines refresh      after_report
AIclicks                       $59              3       daily        execution
Qwairy                         EUR 79           11      daily        briefs
Peec AI                        $95              3       daily        report
Semrush AI Visibility Toolkit  $99              4       daily        report
4 match
```

Prices are the numbers each vendor publishes, in the vendor's own currency. The script does not convert anything.

```console
$ ./pick.sh --beyond-reporting --sort name
tool                           entry_price      engines refresh      after_report
AIclicks                       $59              3       daily        execution
Qwairy                         EUR 79           11      daily        briefs
Rank Prompt                    $49              6       unpublished  execution
Profound                       no public price  n/a     daily        content
4 match
```

```console
$ ./pick.sh --collection interface --min-engines 4
tool                           entry_price      engines refresh      after_report
Allmond                        $29              4       weekly       report
Cloro.dev                      $30              8       on demand    data
2 match
```

Only four of the ten vendors say plainly how they collect answers, so a collection filter shrinks the list fast. That is a finding in itself.

## How it works

```mermaid
flowchart LR
    Q1[collection method] --> F{pick.sh}
    Q2[engines at entry] --> F
    Q3[unit and refresh] --> F
    Q4[after the report] --> F
    CSV[(tools.csv)] --> F
    F --> S[short list]
    CSV --> R[render.sh] --> T[README tables]
```

Each row of `tools.csv` is one entry plan. `render.sh` builds both tables below from it, and `render.sh --check` fails when the README drifts from the data.

## Question 1: what the score represents

An LLM tracking tool sends a fixed set of prompts to AI engines on a schedule and stores what comes back. There are two ways to get that answer.

A tool that drives the chat interface sees what a buyer sees, including the sources shown next to the answer. A tool that calls a model API gets text back, and in many cases no citations and no live web retrieval. Same brand, same day, different visibility number. Neither is wrong, but they measure different things, so a score from one tool should not be compared with a score from another without knowing which method sits behind it.

<!-- TABLE_B:START -->
| Tool | How answers are collected | Refresh | After the report |
| --- | --- | --- | --- |
| [AIclicks](https://aiclicks.io) | Not published | Daily | Publishing and outreach |
| [Qwairy](https://qwairy.co) | Labelled per engine | Daily | Briefs and opportunity lists |
| [Scrunch AI](https://scrunch.com) | Not published | Not published | Reporting plus a crawler layer |
| [Allmond](https://allmond.app) | Live chat interface | Weekly | Reporting only |
| [Rank Prompt](https://rankprompt.com) | Not published | Not published | Publishing and outreach |
| [Profound](https://www.tryprofound.com) | Not published | Daily | Generates content |
| [Semrush AI Visibility Toolkit](https://www.semrush.com/ai-seo/) | Not published | Daily | Reporting only |
| [SE Ranking](https://seranking.com) | Not published | Weekly | Reporting only |
| [Peec AI](https://peec.ai) | Live chat interface | Daily | Reporting only |
| [Cloro.dev](https://cloro.dev) | Live chat interface | On demand | Raw data, you build the rest |
<!-- TABLE_B:END -->

Allmond, Peec AI and Cloro.dev state that they read the live interface. Qwairy labels each engine as interface or API, which is the most useful disclosure on the list. The other six do not say. If the method decides your purchase, ask the vendor for it in writing before you trial anything.

## Question 2: engines on the entry plan

Check the cheapest plan, not the logo wall on the homepage. Entry plans range from three engines to eleven. AIclicks Starter and Peec AI Starter both cover three, but they treat the limit differently. On AIclicks you pick your three from the supported list, and the higher plans raise the count. Peec AI keeps three on every self serve plan and sells extra models as add ons from $35 a month each, so the engine count you want sets the real price.

<!-- TABLE_A:START -->
| Tool | Entry price per month | Engines at entry | Billing unit and allowance | Trial |
| --- | --- | --- | --- | --- |
| [AIclicks](https://aiclicks.io) | $59 | 3 (you pick 3 on Starter) | 30 prompts and 2790 responses | 3 days |
| [Qwairy](https://qwairy.co) | €79 | 11 (6 core plus 5 more) | 2500 credits and unlimited prompts | free plan |
| [Scrunch AI](https://scrunch.com) | $250 | 4 (Core plan only) | 125 prompts | 7 days |
| [Allmond](https://allmond.app) | $29 | 4 | 240 scans | 7 days |
| [Rank Prompt](https://rankprompt.com) | $49 | 6 (all six on every plan) | 150 credits | 7 days with card |
| [Profound](https://www.tryprofound.com) | No public price | Not published | custom plan | demo only |
| [Semrush AI Visibility Toolkit](https://www.semrush.com/ai-seo/) | $99 | 4 | 25 prompts | none |
| [SE Ranking](https://seranking.com) | $129 | 4 | one check is one prompt on one engine | 14 days |
| [Peec AI](https://peec.ai) | $95 | 3 (add ons from $35 each) | 50 prompts | 7 days |
| [Cloro.dev](https://cloro.dev) | $30 | 8 (one API) | 37500 credits | 500 free credits |
<!-- TABLE_A:END -->

Scrunch AI is the other case worth a second look. Its Core plan covers four engines, and Claude, Gemini, Grok, Meta AI and AI Mode need an Enterprise contract. A team that must track Claude cannot do it on a self serve plan there.

## Question 3: billing unit and refresh

Four billing units appear in the table: prompts, scans, credits and checks. To compare any two prices, turn each one into responses per month.

```
responses per month = prompts x engines x runs per month
```

AIclicks Starter publishes 30 prompts on 3 engines, refreshed daily, which gives 30 x 3 x 31 = 2,790 responses, the same figure the [AIclicks pricing page](https://aiclicks.io/pricing) lists. SE Ranking counts one prompt on one engine as one check, so 200 checks is 40 prompts across five engines. Credit based tools such as Qwairy, Rank Prompt and Cloro.dev need one more step, because a credit buys different amounts of work depending on whether it pays for a tracked answer, a generated article or an API call.

Refresh matters as much as price. Allmond and SE Ranking refresh weekly, so a page you updated on Monday shows an effect in a week at the earliest, and attribution gets slower. AIclicks, Qwairy, Peec AI, Profound and the Semrush toolkit run daily. Cloro.dev has no schedule of its own because you call the API when you want data.

## Question 4: what happens after the report

Every tool on the list tells you where you stand. The split is what it does next.

| Group | Tools | What you still have to do |
| --- | --- | --- |
| Reporting only | Peec AI, Semrush toolkit, SE Ranking, Allmond | Everything. You get a chart and decide the work yourself. |
| Briefs and opportunity lists | Qwairy | Write and publish. The tool hands you the plan. |
| Generates content | Profound | Review and publish. Agents draft, billed in credits. |
| Publishing and outreach | AIclicks, Rank Prompt | Approve and monitor. Both generate articles and work the sources that AI engines cite. |
| Crawler layer | Scrunch AI | Fix content. It serves AI crawlers a lighter version of your pages. |
| Raw data | Cloro.dev | Build the dashboard, the alerts and the reports. |

If you already have writers and a PR function, buy the cleanest reporting you can afford. If you do not, a dashboard alone leaves you with a list nobody works through.

## Tool notes

Facts below describe each entry plan. None of them include review scores.

**AIclicks.** [AIclicks](https://aiclicks.io/pricing) Starter costs $59 a month for 30 prompts on 3 engines and refreshes daily, and the daily refresh is not held back for higher tiers. Its agents cover article publishing, Reddit workflows, directory updates and outreach targets drawn from the domains AI engines cite, and a Google Analytics integration ties visibility to AI referral sessions. The trade offs are the three engine limit on Starter and a three day trial, which is short for a daily metric.

**Qwairy.** €79 a month on its pricing page, with 2,500 credits, unlimited prompts and eleven engines across the plan. The weak point is budgeting, since credits are spent on both monitoring and content.

**Scrunch AI.** $250 a month for 125 prompts and four engines. Nothing else on this list works at the CDN layer, but teams with sites that already render cleanly pay a lot for monitoring that costs far less elsewhere.

**Allmond.** $29 for 240 scans on four engines, with weekly automatic scans and client reports that open without a login. It does one job.

**Rank Prompt.** $49 a month for 150 credits, six engines and ten brands, with a Content Studio and outreach campaigns. Credits cover tracking and generation together, so a 150 credit plan is 150 prompt checks or a smaller number of articles, not both. It is cheaper than AIclicks at entry and trades that for a shared credit pool.

**Profound.** Profound's pricing page, last updated 16 November 2026, says the Starter and Growth plans were retired in September 2026 and that only custom Enterprise plans remain. Any list that still shows a $99 Profound plan is out of date. Prompt Volumes, which reports what people ask AI engines, is the reason to talk to them.

**Semrush AI Visibility Toolkit.** A $99 a month add on with 25 prompts, one domain and one user. Extra domains and seats cost $99 each and 50 more prompts cost $60, so most teams hit a paid limit in the first month.

**SE Ranking.** $129 a month with AI tracking inside the SEO suite. Good for agencies that already run client SEO there, slower for AI visibility as a primary metric because of the weekly refresh.

**Peec AI.** $95 a month for 50 prompts, three engines and unlimited seats. The clean interface is the draw, and the engine add ons are the cost.

**Cloro.dev.** $30 a month Lite plan, a free tier of 500 credits, and no dashboard. You get structured answers from the chat interfaces and build the reporting yourself.

## Which one fits which team

- **A team that must act on the findings and has no spare writers:** AIclicks or Rank Prompt. Compare the credit pool of one with the daily refresh of the other.
- **An agency tracking many client brands:** Rank Prompt for brand volume, Allmond for cheap client facing reports.
- **A team already inside Semrush or SE Ranking:** try the native module first. A second login is a harder sell than a paid add on.
- **A team that needs many engines on a small budget:** Qwairy.
- **A large site that AI crawlers struggle to read:** Scrunch AI.
- **A team with engineers and a warehouse:** Cloro.dev.

Before you pay, ask two questions. Which engines does my buyer actually use, and do I have people to act on what the tool finds?

## Options

| Flag | Values | Effect |
| --- | --- | --- |
| `--collection` | interface, api, mixed, unpublished | Keep tools with that collection method |
| `--refresh` | daily, weekly, on demand, unpublished | Keep tools with that refresh |
| `--action` | report, briefs, content, execution, crawler, data | Keep tools with that after report behaviour |
| `--beyond-reporting` | none | Keep briefs, content and execution tools |
| `--min-engines` | number | Engines on the entry plan, tools with no published count are dropped |
| `--max-price` | number | Entry price as published, tools with no public price are dropped |
| `--sort` | price, engines, name | Sort order, price by default |

`./render.sh --write` rewrites the two tables in this file from `tools.csv`, and `./render.sh --check` exits 1 when they are stale.

## Use cases

- Build a shortlist of daily refresh tools under a monthly cap before booking demos.
- Find the tools that go beyond reporting: `./pick.sh --beyond-reporting`.
- Check which vendors disclose their collection method: `./pick.sh --collection interface` and `--collection mixed`.
- Keep your own copy of `tools.csv`, add the vendors you are testing, and rerun the filters.

## Common errors

| Message | Cause and fix |
| --- | --- |
| `pick.sh: unknown option --engines` | The flag is `--min-engines`. The script exits with code 2. |
| `0 match` | The filters together exclude every row. Drop one. Remember that tools with an empty price or engine count are dropped by `--max-price` and `--min-engines`. |
| `README tables are stale, run ./render.sh --write` | `tools.csv` changed after the tables were built. Run the write command and commit both files. |
| `awk: command not found` | Run the scripts from Git Bash on Windows or install awk. |
| Fields shifted in the output | A value in `tools.csv` contains a comma. Use "plus" or "and" instead. |

Run the tests with:

```console
$ sh tests/run.sh
ok   interface collection
ok   daily and under 100
ok   beyond reporting
ok   six or more engines
ok   no match is reported
ok   profound has no price so max price drops it
ok   first row is the cheapest
ok   unknown option exits 2
ok   bad sort exits 2
ok   README tables match tools.csv
ok   every csv row has 14 fields
ok   ten tools in the dataset
```

## FAQ

**What are LLM visibility tools?**
LLM visibility tools run a fixed set of prompts across AI assistants such as ChatGPT, Perplexity, Gemini and Claude on a schedule, then record whether your brand was named, how it ranked against competitors, which sources were cited and how it was described.

**What does the best tool for tracking LLM brand visibility cost?**
Entry plans here run from $29 to $250 a month, and most sit between $49 and $99. The prices use different units, so convert to responses per month before you compare.

**Why do two tools show different visibility scores for the same brand?**
Answers vary by session, country and whether the model searched the web. Tools also collect differently, since some read the chat interface and others call a model API.

**Can I track LLM visibility for free?**
Partly. Qwairy has a free plan and Cloro.dev gives 500 free credits a month. Continuous tracking across several engines needs a paid plan on every tool listed.

**How many prompts should I start with?**
Start with 25 to 50 prompts that match how buyers phrase questions in your category, then expand once you see which prompts competitors own. AIclicks documents how it [defines visibility](https://docs.aiclicks.io/metrics-overview) if you want a formula to copy.

## How fresh is this

Prices marked live in the `checked` column of `tools.csv` were read from the vendor pages on 14 December 2026. Allmond and SE Ranking rows come from a roundup published in November 2026 and were not reopened, although the Allmond entry price and scan count match third party software listings. Collection methods and refresh rates come from vendor statements, so confirm them on the vendor page before you buy.

## Contributing

Corrections with a vendor link are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

MIT, see [LICENSE](LICENSE). The code and the analysis in this repo are original.

## Related repositories

- [best-llm-tracking-tools](https://github.com/SharonVivenix/best-llm-tracking-tools): the same tools compared by sample size and cost per 1,000 answers.
- [best-ai-optimization-tools](https://github.com/SharonVivenix/best-ai-optimization-tools): AI visibility tools scored on a seven step loop.
- [best-peec-ai-alternatives](https://github.com/SharonVivenix/best-peec-ai-alternatives): plan solver for the engines you need.
- [best-grok-tracking-tools](https://github.com/SharonVivenix/best-grok-tracking-tools): tools priced by the plan that includes Grok.
