<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=custojusto-scraper"><img src="images/banner.png" alt="CustoJusto Scraper API by Piloterr – scrape CustoJusto data as JSON" width="100%"></a>
</p>

# CustoJusto Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=custojusto-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr CustoJusto Scraper API** lets you extract public data from CustoJusto as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **CustoJusto Ad API** — Read one CustoJusto ad with price, location, rooms, area, energy class, description, photos and seller.
- **CustoJusto Search API** — Search CustoJusto classifieds in Portugal by keyword or category URL, with price, location, rooms, area and seller.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [CustoJusto Ad API](#custojusto-ad-api) | `/v2/custojusto/ad` | 200 | Read one CustoJusto ad with price, location, rooms, area, energy class, description, photos and seller. |
| [CustoJusto Search API](#custojusto-search-api) | `/v2/custojusto/search` | 200 | Search CustoJusto classifieds in Portugal by keyword or category URL, with price, location, rooms, area and seller. |

## Table of contents

- [How it works](#how-it-works)
- [CustoJusto Ad API](#custojusto-ad-api)
- [CustoJusto Search API](#custojusto-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=custojusto-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## CustoJusto Ad API

Read one CustoJusto ad with price, location, rooms, area, energy class, description, photos and seller.

`GET | POST https://api.piloterr.com/v2/custojusto/ad` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of an ad on custojusto.pt, ending with the ad number. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/custojusto/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.custojusto.pt/aveiro/imobiliario/apartamentos/apartamento-t3-em-pacos-de-bra-45586574",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type CustojustoAd = {
  id?: string;
  url?: string;
  image?: string;
  price?: number;
  rooms?: string;
  title?: string;
  images?: string[];
  area_sqm?: number;
  category?: string;
  location?: string;
  posted_at?: string;
  reference?: string;
  attributes?: {
    name?: string;
    value?: string;
  }[];
  description?: string;
  seller_name?: string;
  seller_type?: string;
  transaction?: string;
  price_display?: string;
  construction_year?: number;
  energy_certificate?: string;
};

const params = new URLSearchParams({
  "query": "https://www.custojusto.pt/aveiro/imobiliario/apartamentos/apartamento-t3-em-pacos-de-bra-45586574",
});

const response = await fetch(`https://api.piloterr.com/v2/custojusto/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as CustojustoAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/custojusto/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.custojusto.pt/aveiro/imobiliario/apartamentos/apartamento-t3-em-pacos-de-bra-45586574"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "45586574",
  "url": "https://www.custojusto.pt/aveiro/imobiliario/apartamentos/apartamento-t3-em-pacos-de-bra-45586574",
  "image": "https://prod-images.custojusto.pt/play/506184811-apartamento-t3-em-pacos-de-brandao-aveiro-conforto-espaco-e-funcionalidade.jpg",
  "price": 295000,
  "rooms": "T3",
  "title": "Apartamento t3 em paços de brandão aveiro | conforto, espaço e funcionalidade",
  "images": [
    "https://prod-images.custojusto.pt/play/506184811-apartamento-t3-em-pacos-de-brandao-aveiro-conforto-espaco-e-funcionalidade.jpg"
  ],
  "area_sqm": 127,
  "category": "Apartamentos",
  "location": "Paços de Brandão, Santa Maria da Feira, Aveiro",
  "posted_at": "2026-12-18",
  "reference": "065286",
  "attributes": [
    {
      "name": "Rooms",
      "value": "T3"
    },
    {
      "name": "Area",
      "value": "127 m²"
    }
  ],
  "description": "Este apartamento T3, situado em Paços de Brandão, no concelho de Santa Maria da Feira, distrito de Aveiro, destaca-se pelas suas áreas ge…",
  "seller_name": "example",
  "seller_type": "company",
  "transaction": "sell",
  "price_display": "295 000 €",
  "construction_year": 1990,
  "energy_certificate": "C"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Ad number. |
| `url` | string | URL of the ad. |
| `image` | string | Main photo URL. |
| `price` | integer | Price in euros, or null. |
| `rooms` | string | Room layout such as T3, or null. |
| `title` | string | Title of the ad. |
| `images` | string[] | Photo URLs. |
| `area_sqm` | integer | Area in square metres, or null. |
| `category` | string | Category of the ad. |
| `location` | string | Parish, county and district. |
| `posted_at` | string | Publication date, YYYY-MM-DD. |
| `reference` | string | Reference given by the seller, or null. |
| `attributes[]` | object[] | Rooms, area, energy class and construction year as name and value pairs. |
| `attributes[].name` | string |  |
| `attributes[].value` | string |  |
| `description` | string | Text written by the seller. |
| `seller_name` | string | Name shown for the seller. |
| `seller_type` | string | company or private. |
| `transaction` | string | sell, let or buy. |
| `price_display` | string | Price written with the euro sign. |
| `construction_year` | integer | Year of construction, or null. |
| `energy_certificate` | string | Energy class, or null. |

## CustoJusto Search API

Search CustoJusto classifieds in Portugal by keyword or category URL, with price, location, rooms, area and seller.

`GET | POST https://api.piloterr.com/v2/custojusto/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A keyword, or the URL of a CustoJusto category or results page. A keyword searches property ads. A URL is read as given, including its o page value. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/custojusto/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "porto",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type CustojustoSearch = {
  results?: {
    id?: string;
    url?: string;
    image?: string;
    price?: number;
    rooms?: string;
    title?: string;
    area_sqm?: number;
    category?: string;
    location?: string;
    posted_at?: string;
    seller_name?: string;
    seller_type?: string;
    transaction?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "porto",
});

const response = await fetch(`https://api.piloterr.com/v2/custojusto/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as CustojustoSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/custojusto/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "porto"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "45605533",
      "url": "https://www.custojusto.pt/porto/imobiliario/apartamentos/t0-renovado-com-varanda-e-elev-45605533",
      "image": "https://prod-images.custojusto.pt/gallery/1523370106-t0-renovado-com-varanda-e-elevador.jpg",
      "price": 700,
      "rooms": "T0",
      "title": "T0 renovado com varanda e elevador",
      "area_sqm": 33,
      "category": "Apartamentos",
      "location": "Bonfim, Porto",
      "posted_at": "2026-12-28",
      "seller_name": "example",
      "seller_type": "company",
      "transaction": "let",
      "price_display": "700 €"
    },
    {
      "id": "45477256",
      "url": "https://www.custojusto.pt/porto/imobiliario/apartamentos/apartamento-t0-novo-45477256",
      "image": "https://prod-images.custojusto.pt/gallery/8740485206-apartamento-t0-novo.jpg",
      "price": 205000,
      "rooms": "T0",
      "title": "Apartamento t0 novo",
      "area_sqm": 36,
      "category": "Apartamentos",
      "location": "São Mamede de Infesta e Senhora da Hora, Matosinhos, Porto",
      "posted_at": "2026-12-28",
      "seller_name": "example",
      "seller_type": "company",
      "transaction": "sell",
      "price_display": "205 000 €"
    }
  ],
  "pagination": {
    "next": "https://www.custojusto.pt/portugal/imobiliario/q/porto?o=2",
    "page": 1,
    "per_page": 40,
    "total_pages": 139,
    "total_results": 5558
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Ads of the page: id, title, url, price, price_display, location, image, posted_at, category, rooms, area_sqm, transaction, seller_name and seller_type. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].rooms` | string |  |
| `results[].title` | string |  |
| `results[].area_sqm` | integer |  |
| `results[].category` | string |  |
| `results[].location` | string |  |
| `results[].posted_at` | string |  |
| `results[].seller_name` | string |  |
| `results[].seller_type` | string |  |
| `results[].transaction` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | page, per_page (ads returned), total_results, total_pages and next, the URL of the following page or null. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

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
- **One API key, hundreds of sources** — CustoJusto plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=custojusto-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape CustoJusto?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/custojusto/ad` **200**, `/v2/custojusto/search` **200**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=custojusto-scraper) for plans.

### What data does the CustoJusto API return?

Each endpoint returns structured JSON: **CustoJusto Ad** — `id`, `url`, `image`, `price`, `rooms`, `title`; **CustoJusto Search** — `results[]`, `results[].id`, `results[].url`, `results[].image`, `results[].price`, `results[].rooms`.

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
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=custojusto-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=custojusto-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=custojusto-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=custojusto-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>CustoJusto is a trademark of its respective owner. This repository is not affiliated with or endorsed by CustoJusto. Examples are released under the MIT license.</sub>
