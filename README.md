<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=therealdeal-scraper"><img src="images/banner.png" alt="The Real Deal Scraper API by Piloterr – scrape The Real Deal data as JSON" width="100%"></a>
</p>

# The Real Deal Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=therealdeal-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr The Real Deal Scraper API** lets you extract public data from The Real Deal as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **The Real Deal Article API** — Get the headline, byline, dates, section, image and full text of a story from The Real Deal, a US real estate news site, from its URL.
- **The Real Deal Search API** — List stories from The Real Deal, a US real estate news site, from its front page, a market page URL or headline words, with links and pictures.

Use it for media monitoring, news aggregation, sentiment analysis, market intelligence or grounding LLM answers with fresh articles.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [The Real Deal Article API](#the-real-deal-article-api) | `/v2/therealdeal/article` | 100 | Get the headline, byline, dates, section, image and full text of a story from The Real Deal, a US real estate news site, from its URL. |
| [The Real Deal Search API](#the-real-deal-search-api) | `/v2/therealdeal/search` | 100 | List stories from The Real Deal, a US real estate news site, from its front page, a market page URL or headline words, with links and pictures. |

## Table of contents

- [How it works](#how-it-works)
- [The Real Deal Article API](#the-real-deal-article-api)
- [The Real Deal Search API](#the-real-deal-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=therealdeal-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## The Real Deal Article API

Get the headline, byline, dates, section, image and full text of a story from The Real Deal, a US real estate news site, from its URL.

`GET | POST https://api.piloterr.com/v2/therealdeal/article` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of a story on therealdeal.com, or its path. The url values returned by The Real Deal Search work as they are. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/therealdeal/article",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://therealdeal.com/new-york/2026/12/24/hochul-signs-data-center-bill-extending-moratorium/",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type TheRealDealArticle = {
  url?: string;
  title?: string;
  authors?: string[];
  section?: string;
  image_url?: string;
  paragraphs?: string[];
  description?: string;
  published_at?: string;
  updated_at?: string;
};

const params = new URLSearchParams({
  "query": "https://therealdeal.com/new-york/2026/12/24/hochul-signs-data-center-bill-extending-moratorium/",
});

const response = await fetch(`https://api.piloterr.com/v2/therealdeal/article?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as TheRealDealArticle;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/therealdeal/article
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://therealdeal.com/new-york/2026/12/24/hochul-signs-data-center-bill-extending-moratorium/"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://therealdeal.com/new-york/2026/12/24/hochul-signs-data-center-bill-extending-moratorium/",
  "title": "Hochul approves data center ban with last-minute bill signing",
  "authors": [
    "example"
  ],
  "section": "Politics",
  "image_url": "https://static.therealdeal.com/wp-content/uploads/2026/12/Hochul-approves-data-center-ban-with-last-minute-bill-signing--300x200.jpg",
  "paragraphs": [
    "New York will place more restrictions on large data center projects, after Gov. Hochul reached an 11th-hour deal with lawmakers Wednesday.",
    "The bill Hochul signed extends the moratorium on development of hyperscale data centers by another six months, through the end of 2027 an…"
  ],
  "description": "New York will place more restrictions on large data center projects, after Gov. Hochul reached an 11th-hour deal with lawmakers Wednesday…",
  "published_at": "2026-12-24T17:45:00+00:00"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string | URL of the story that was read. |
| `title` | string | Headline of the story. |
| `authors` | string[] | Names credited on the story. |
| `section` | string | Section of the publication, such as Politics or Commercial. |
| `image_url` | string | URL of the main image. |
| `paragraphs` | string[] | Body text in reading order, subheadings included, one string per block. |
| `description` | string | Summary published with the story; it can be a long excerpt ending with an ellipsis. |
| `published_at` | string | Publication date and time, ISO 8601. |
| `updated_at` | string | Date and time of the last update, ISO 8601, when the page gives one. |

## The Real Deal Search API

List stories from The Real Deal, a US real estate news site, from its front page, a market page URL or headline words, with links and pictures.

`GET | POST https://api.piloterr.com/v2/therealdeal/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | — | Words matched against front page headlines, or a therealdeal.com page URL such as a market page. Leave empty to list the front page. |
| `page` | number | — | Page of the list, starting at 1, with 20 stories per page. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/therealdeal/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "office",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type TheRealDealSearch = {
  results?: {
    url?: string;
    title?: string;
    image_url?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "office",
});

const response = await fetch(`https://api.piloterr.com/v2/therealdeal/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as TheRealDealSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/therealdeal/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "office"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://therealdeal.com/miami/2026/12/24/these-are-south-floridas-top-office-leases-in-2026/",
      "title": "Steve Ross’ 254K Boca lease leads South Florida’s biggest office deals",
      "image_url": "https://static.therealdeal.com/wp-content/uploads/2026/12/MIA_EOY-Biggest-Office-Leases-200x133.jpg"
    },
    {
      "url": "https://therealdeal.com/new-york/2026/12/26/outer-borough-offices-are-still-waiting-for-their-moment/",
      "title": "Outer borough offices are still waiting for their moment",
      "image_url": "https://static.therealdeal.com/wp-content/uploads/2026/12/NY-Biggest-Brooklyn-Queens-office-leases-300x200.jpg"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 6,
    "total_pages": 1,
    "total_results": 6
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Cards of this page: title, url and, when shown, image_url. |
| `results[].url` | string |  |
| `results[].title` | string |  |
| `results[].image_url` | string |  |
| `pagination` | object | page, per_page (cards returned), total_results, total_pages and next. next is always null; ask for the following page with page. |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Article | Search |
|---|---|---|
| cURL (Bash) | [`article`](examples/curl/article.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`article`](examples/php/article.php) | [`search`](examples/php/search.php) |
| C# | [`article`](examples/csharp/Article.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`article`](examples/go/article.go) | [`search`](examples/go/search.go) |
| Java | [`article`](examples/java/ArticleExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`article`](examples/ruby/article.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`article`](examples/nodejs/article.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Media monitoring** — Track mentions of your brand, competitors or topics as soon as stories are published.
- **News aggregation** — Build feeds and digests from front pages, sections and keyword searches.
- **NLP & sentiment analysis** — Run classification, entity extraction or sentiment models on clean article text.
- **Market intelligence** — Follow sector news for research, alerts and reports.
- **LLM grounding** — Feed AI agents and RAG pipelines with fresh, structured articles.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — The Real Deal plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=therealdeal-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape The Real Deal?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice. Article text is usually protected by copyright: monitoring headlines and links is common, but republishing full articles generally requires the publisher's permission.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/therealdeal/article` **100**, `/v2/therealdeal/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=therealdeal-scraper) for plans.

### What data does the The Real Deal API return?

Each endpoint returns structured JSON: **The Real Deal Article** — `url`, `title`, `authors`, `section`, `image_url`, `paragraphs`; **The Real Deal Search** — `results[]`, `results[].url`, `results[].title`, `results[].image_url`, `pagination`, `pagination.next`.

### How do I paginate The Real Deal results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [20 Minutes Scraper API](https://github.com/piloterr/20minutes-scraper)
- [ABC News Australia Scraper API](https://github.com/piloterr/abcnetau-scraper)
- [Actu-Environnement Scraper API](https://github.com/piloterr/actuenvironnement-scraper)
- [Al Jazeera Scraper API](https://github.com/piloterr/aljazeera-scraper)
- [Al-Monitor Scraper API](https://github.com/piloterr/almonitor-scraper)
- [Ars Technica Scraper API](https://github.com/piloterr/arstechnica-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=therealdeal-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=therealdeal-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=therealdeal-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=therealdeal-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>The Real Deal is a trademark of its respective owner. This repository is not affiliated with or endorsed by The Real Deal. Examples are released under the MIT license.</sub>
