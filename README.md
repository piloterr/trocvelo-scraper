<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=trocvelo-scraper"><img src="images/banner.png" alt="Troc-Vélo Scraper API by Piloterr – scrape Troc-Vélo data as JSON" width="100%"></a>
</p>

# Troc-Vélo Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=trocvelo-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Troc-Vélo Scraper API** lets you extract public data from Troc-Vélo as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Troc-Vélo Ad API** — Read one Troc-Vélo bike ad with price, brand, size, condition, components, town, text and photo links.
- **Troc-Vélo Search API** — Search used bikes and parts on Troc-Vélo by keyword or listing URL, with price, brand, year, size, condition, location and seller name.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Troc-Vélo Ad API](#troc-vélo-ad-api) | `/v2/trocvelo/ad` | 100 | Read one Troc-Vélo bike ad with price, brand, size, condition, components, town, text and photo links. |
| [Troc-Vélo Search API](#troc-vélo-search-api) | `/v2/trocvelo/search` | 100 | Search used bikes and parts on Troc-Vélo by keyword or listing URL, with price, brand, year, size, condition, location and seller name. |

## Table of contents

- [How it works](#how-it-works)
- [Troc-Vélo Ad API](#troc-vélo-ad-api)
- [Troc-Vélo Search API](#troc-vélo-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=trocvelo-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Troc-Vélo Ad API

Read one Troc-Vélo bike ad with price, brand, size, condition, components, town, text and photo links.

`GET | POST https://api.piloterr.com/v2/trocvelo/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of an ad on troc-velo.com. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/trocvelo/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.troc-velo.com/fr-fr/annonce/bh-aerolight-chrono-4314078",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type TrocVloAd = {
  id?: string;
  url?: string;
  name?: string;
  size?: string;
  year?: number;
  brand?: string;
  image?: string;
  price?: number;
  brakes?: string;
  images?: string[];
  currency?: string;
  groupset?: string;
  location?: string;
  condition?: string;
  discipline?: string;
  description?: string;
  price_display?: string;
  frame_material?: string;
};

const params = new URLSearchParams({
  "query": "https://www.troc-velo.com/fr-fr/annonce/bh-aerolight-chrono-4314078",
});

const response = await fetch(`https://api.piloterr.com/v2/trocvelo/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as TrocVloAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/trocvelo/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.troc-velo.com/fr-fr/annonce/bh-aerolight-chrono-4314078"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "4314078",
  "url": "https://www.troc-velo.com/fr-fr/annonce/bh-aerolight-chrono-4314078",
  "name": "Bh aerolight chrono",
  "size": "M",
  "year": 2018,
  "brand": "BH",
  "image": "https://media-cdn.troc-velo.com/full/main/bikeAds/78/14078/4314078/4314078-bh-aerolight-chrono-4314078-1794776501.jpg",
  "price": 1499,
  "brakes": "Patins",
  "images": [
    "https://media-cdn.troc-velo.com/full/main/bikeAds/78/14078/4314078/4314078-bh-aerolight-chrono-4314078-1794776501.jpg"
  ],
  "currency": "EUR",
  "groupset": "Shimano Ultegra Di2",
  "location": "Saint-Nazaire (44600)",
  "condition": "Très bon état",
  "discipline": "CLM",
  "description": "Vélo BH chrono aerolight TTCadre carbone taille M Année 2018 Cockpit carbone Métron Vision Trimax Pédalier carbone Metron Vision (54/42) …",
  "price_display": "1499 €",
  "frame_material": "Carbone"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Ad number. |
| `url` | string | Ad URL. |
| `name` | string | Ad title. |
| `size` | string | Frame or item size. |
| `year` | integer | Model year. |
| `brand` | string | Bike or part brand. |
| `image` | string | First photo URL. |
| `price` | integer | Asking price as a number. |
| `brakes` | string | Brake type. |
| `images` | string[] | Photo URLs. |
| `currency` | string | Currency code. |
| `groupset` | string | Groupset. |
| `location` | string | Town and postcode. |
| `condition` | string | Condition, in French. |
| `discipline` | string | Riding discipline. |
| `description` | string | Text of the ad. |
| `price_display` | string | Price with the euro sign. |
| `frame_material` | string | Frame material. |

## Troc-Vélo Search API

Search used bikes and parts on Troc-Vélo by keyword or listing URL, with price, brand, year, size, condition, location and seller name.

`GET | POST https://api.piloterr.com/v2/trocvelo/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword, or the URL of a listing page on troc-velo.com such as a category. An ad URL is rejected. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/trocvelo/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.troc-velo.com/fr-fr/categorie/velos-complets",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type TrocVloSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    size?: string;
    year?: unknown;
    brand?: string;
    image?: string;
    price?: number;
    currency?: string;
    location?: string;
    condition?: string;
    seller_name?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: unknown;
  };
};

const params = new URLSearchParams({
  "query": "https://www.troc-velo.com/fr-fr/categorie/velos-complets",
});

const response = await fetch(`https://api.piloterr.com/v2/trocvelo/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as TrocVloSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/trocvelo/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.troc-velo.com/fr-fr/categorie/velos-complets"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "4332388",
      "url": "https://www.troc-velo.com/fr-fr/annonce/vends-cyclo-cross-marque-cpu-4332388",
      "name": "Vends cyclo-cross marque CPU",
      "size": "S",
      "year": null,
      "brand": "CPU",
      "image": "https://media-cdn.troc-velo.com/list/main/bikeAds/388/32388/4332388/4332388-vends-cyclo-cross-marque-cpu-4332388-1798277482.jpeg",
      "price": 800,
      "currency": "EUR",
      "location": "SAINT VINCENT (43800)",
      "condition": "Bon état",
      "seller_name": "example",
      "price_display": "800 €"
    },
    {
      "id": "4329200",
      "url": "https://www.troc-velo.com/fr-fr/annonce/vttae-cube-race-s-4329200",
      "name": "Vttae Cube Race S",
      "size": "S",
      "year": 2023,
      "brand": "CUBE",
      "image": "https://media-cdn.troc-velo.com/list/main/bikeAds/200/29200/4329200/4329200-vttae-cube-race-s-4329200-1797686090.jpg",
      "price": 2600,
      "currency": "EUR",
      "location": "Bizanet (11200)",
      "condition": "Comme neuf",
      "seller_name": "example",
      "price_display": "2600 €"
    }
  ],
  "pagination": {
    "next": "https://www.troc-velo.com/fr-fr/recherche?mot=trek&p=2",
    "page": 1,
    "per_page": 30,
    "total_pages": null,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Ads of the page: id, name, url, price, price_display, currency, brand, year, size, condition, location, seller_name and image. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].size` | string |  |
| `results[].year` | null |  |
| `results[].brand` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].currency` | string |  |
| `results[].location` | string |  |
| `results[].condition` | string |  |
| `results[].seller_name` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | page, per_page (ads returned), next (URL of the following page or null), total_results and total_pages (always null). |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | null |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Troc-Vélo plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=trocvelo-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Troc-Vélo?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/trocvelo/ad` **100**, `/v2/trocvelo/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=trocvelo-scraper) for plans.

### What data does the Troc-Vélo API return?

Each endpoint returns structured JSON: **Troc-Vélo Ad** — `id`, `url`, `name`, `size`, `year`, `brand`; **Troc-Vélo Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].size`, `results[].year`.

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

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=trocvelo-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=trocvelo-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=trocvelo-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=trocvelo-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Troc-Vélo is a trademark of its respective owner. This repository is not affiliated with or endorsed by Troc-Vélo. Examples are released under the MIT license.</sub>
