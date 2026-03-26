# How Vercel is Adapting SEO for LLMs and AI Search

**Source:** https://vercel.com/blog/how-were-adapting-seo-for-llms-and-ai-search

---

![Featured Image](./media/31-how-vercel-is-adapting-seo-for-llms_1.png)

## The Shift

AI-first interfaces like ChatGPT and Google AI Overviews now answer questions before users ever click a link. ChatGPT refers ~10% of new Vercel signups (up from 4.8% previous month, 1% six months ago). Google AI Overviews reduce clicks by up to 34.5%.

## Balancing Traditional SEO and LLM SEO

Don't abandon traditional SEO — add depth and breadth.

| Traditional SEO | LLM SEO | Both |
|---|---|---|
| Backlinks | Embedding-based relevance | Crawlable pages |
| Volume-based keywords | Natural-language queries | Clear heading hierarchy |
| SERP rankings | RAG index visibility | Fresh content |
| Anchor text | Concept clarity | Schema markup |
| Link equity | Community mentions (GitHub, Reddit) | Fast static HTML |

**Core principle:** Depth and clarity matter more than repetition. LLMs interpret meaning, not match keywords.

## What LLMs Actually Reward

### Find a Frontier Concept
LLMs favor the first or clearest explanation of a concept. Monitor Twitter, Reddit, GitHub, Discord for emerging questions. Find gaps where competitors are shallow.

### Publish the Definitive Source
Go beyond surface-level coverage. Include metrics, code blocks, tables, expert quotes. Write for extraction — short, self-contained insights are more likely to be cited.

**Litmus test:** "Could a competitor easily replicate this tomorrow?" If yes, dig deeper.

### Structure for Machines
- Clean heading hierarchies (H1 → H2 → H3)
- Schema.org / JSON-LD markup
- Semantic HTML elements
- Most AI crawlers don't execute JavaScript → use SSR/SSG/ISR

### Seed Authentic Citations
- Share in threads, AMAs, changelogs, product demos
- Create open-source resources others reference
- Focus on high-signal channels: Reddit, GitHub, Hacker News, Twitter/X, LinkedIn
- Organic citations > paid links in training data

### Set a Refresh Cadence
- Fix 404s, update lastmod, keep sitemap clean
- Review content at 30, 90, 180 days
- Refresh stale content, expand what works

## Tracking AI Impact
- Source citations in Perplexity, AI Overviews, ChatGPT
- Referrer traffic from chat.openai.com, perplexity.ai, claude.ai
- Mentances on community forums and social media
- Index coverage via Google Search Console and Bing Webmaster Tools

## Final Thought
"We're moving from search ranking to answer shaping. You're not just optimizing for humans — you're also optimizing for models that decide what humans see."
