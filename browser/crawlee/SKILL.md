---
name: crawlee
description: Web scraping and crawling with Crawlee (by Apify). Use for scraping websites, extracting data, following links.
---

# Crawlee

Crawlee is a web scraping/crawling library with Playwright integration.

## Quick Usage

```bash
# Scrape a single URL
cd /root/clawd/crawlee-workspace
node scrape.js https://example.com
```

Output is JSON with: url, title, meta, textContent, links, scrapedAt

## Workspace

All Crawlee scripts live in: `/root/clawd/crawlee-workspace/`

## Creating Custom Crawlers

```javascript
const { PlaywrightCrawler, Dataset } = require('crawlee');

const crawler = new PlaywrightCrawler({
    maxConcurrency: 5,
    
    async requestHandler({ page, request, enqueueLinks }) {
        // Your scraping logic
        const title = await page.title();
        
        // Save data
        await Dataset.pushData({ url: request.url, title });
        
        // Follow links (optional)
        await enqueueLinks({ globs: ['https://example.com/**'] });
    },
});

await crawler.run(['https://example.com']);
```

## Key Features

- **PlaywrightCrawler** - Full browser automation
- **CheerioCrawler** - Fast HTML-only (no JS)
- **Dataset** - Auto-saves scraped data
- **RequestQueue** - Manages URLs to crawl
- **enqueueLinks** - Auto-discover and follow links

## Docs

https://crawlee.dev/docs/quick-start
