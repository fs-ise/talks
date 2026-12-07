
# Presentation notes

Target: 15 min

TODO/TBD: demonstrate a working artifact (maybe in agent mode?)
-> depending on time available (15min / 30 min ??)

Update QR code (last slide)

Introduce author team

## Opening / author introduction (before problem; ~15–20 seconds)

> "Hello everyone. We're pleased to share our research on *Advancing Literature Review Automation through API-Based Searches: Design of an Independent Emulator*. This is a student paper by Anna Geßler and Karl Schnickmann. And my name is Gerit Wagner."

## Problem — GW (~5:00)

<!--
**Slide: Literature searches as an automation bottleneck**  
**Purpose:** Move from a familiar literature-review workflow to the more general design challenge: can we improve search functionality without controlling the underlying infrastructure?
-->

### 0:00–1:00 — Literature search remains a bottleneck

> "When we conduct literature reviews, one of the recurring bottlenecks is the literature search itself. Think about a fairly typical workflow: we navigate to a database interface, perhaps Web of Science or EBSCOhost. We enter our search query, select filters, export the results, and then import these records into our literature review software."

> "And this is rarely a one-time operation. We might revise the search query or reviewers ask us to update the search before publication. Each time, we have to repeat many of these manual steps."

> "Many of the operational steps are repetitive and do not really benefit from human judgment. **So, when we think about automating literature reviews, this is a natural starting point: automating routine search operations while allowing researchers to focus on activities where their expertise adds value.**"

[Gesture to the conventional web-interface workflow in the context figure. Don't spend time explaining every box.]

### 1:00–2:00 — APIs are promising, especially Crossref

> "A promising alternative is to conduct these searches through application programming interfaces, or APIs. Instead of manually navigating a website, software can submit requests, retrieve metadata, and directly integrate results into an automated literature review pipeline."

> "This also an area where Information Systems research is making contributions. Recent tools, including permusearch, LitBaskets and LitSonar, demonstrate how APIs can support more systematic and iterative literature searches."

> "One particularly interesting source is Crossref. Crossref maintains a very large, interdisciplinary collection of metadata registered with DOIs. And importantly, its metadata can be reused and shared openly."

> "This is a key difference compared to proprietary databases like Web of Science or Scopus, where restrictions on redistributing search result exports limit what we can publish and share with other researchers."

[Point out Crossref and the API pathway. Say 'Crossref-registered DOI metadata,' not 'every DOI-registered paper.' Avoid categorical claims about other providers' licences.]

### 2:00–3:00 — The gap: APIs do not necessarily support academic queries

> "But there's a catch. Having an API does not automatically mean that we can execute the search queries we actually need for a literature review."

> "In a systematic search, we typically combine different terms for the same concept with OR, and different concepts with AND."

> "Crossref's API does not natively support these structured Boolean queries. It provides useful retrieval capabilities, but we cannot simply submit an arbitrary nested AND/OR query and expect the API to execute its logic."

> "And Crossref is not an isolated case. Gusenbauer and Haddaway examined 28 academic search systems and found substantial limitations in their support for Boolean searching. So there is a broader mismatch between the requirements of rigorous literature searches and the functionality that search infrastructure provides."

[Emphasize the contrast: comprehensive, open corpus versus limited query expressiveness. Avoid saying Crossref has no search capabilities at all.]

### 3:00–4:00 — Why relying on providers is insufficient

> "Now, how has the research community typically responded to such limitations? Often, by identifying missing requirements and calling on database providers to improve their systems. But it also makes methodological innovation dependent on the providers' resources and priorities."

> "Crossref offers a striking example. Researchers and developers have repeatedly asked for Boolean query support in its community discussions. Some of these requests date back several years, approaching a decade. There have been responses and discussions, but the functionality we need still has not been implemented in the API."

[If referring to the forum history, avoid claiming knowledge about Crossref's future development plans.]

### 4:00–5:00 — Reframe as a design opportunity

> "The point is not to criticize Crossref. But, in our view, it raises a more general and interesting design question. When our research methods depend on infrastructure that we don't control, do we simply have to accept the limitations of that infrastructure? Or can we develop complementary components that address those limitations independently?"

> "We certainly don't want to build another Crossref. It is a fantastic open resource and one that requires a lot of effort to curate."

> "But perhaps there is a middle ground: we continue to use existing APIs, while implementing selected search capabilities locally, outside the provider's system. That would allow methodologists and tool developers to take a more active role in advancing the tools that support our research."

> "This is the opportunity we're exploring: not the replacement of APIs and data provider, but independence in how we process and execute queries."

[Pause briefly before moving to the Objective slide. Do not introduce QuEALS architecture yet; Karl covers design and implementation.]

## Objective — GW (~1:00)

**Slide: Objective**  
**Purpose:** State the general research question, differentiate the broader requirements from the implemented scope, and hand over to Karl.

### 0:00–0:30 — Research question

> "Our broad research question is therefore: *How can limitations of APIs be overcome without relying on search-system providers?*"

> "More specifically, we investigate whether we can emulate search functionality outside the API, while continuing to use the provider's infrastructure for retrieving records. We take a design science approach and develop QuEALS — Query Emulation for Academic Literature Searches — to explore this possibility."

[Point to the research question. Reveal the requirements if using the slide fragment.]

### 0:30–1:00 — Requirements, scope, and transition

> "Of course, academic literature searches involve more than one requirement: Boolean operators, nested queries, exact phrases, search fields, proximity operators, and wildcards, among others."

> "In this study, we deliberately focus on a foundational subset: nested Boolean AND and OR, together with exact term matching, implemented for the Crossref API. Other capabilities, including NOT and proximity operators, remain outside our present scope."

> "Karl will now explain how we designed and implemented this independent emulation layer."

[Emphasize **implemented versus future** functionality. Pause for the handover.]




## Design & Develompent KS: 4 min

Includes demonstration


## Evaluation: Errors GW : 3 min


"Let me briefly walk you through our evaluation of errors.

We use this example query, which combines *strategy* OR *strategic* as the first concept block, and *technology* OR *digital* as the second, connected by AND.

Now, among all records available in Crossref, some match this query and others don't. When we use QuEALS to emulate the query, two types of errors could occur.

First, **false positives**: records we retrieve that do not actually match the query. Second, **false negatives**: records that match the query but are missed by QuEALS.

Let's start with false positives.

Here, the evaluation is relatively straightforward: we examine all retrieved records and check whether they satisfy the query.

Since we're dealing with more than 11,000 records, we automated this validation using our *search-query* library, which parses the query and evaluates each record programmatically.

**The result: zero false positives**, both for this query and the other queries we tested.

Now, false negatives are more challenging because, by definition, we're looking for records we haven't retrieved.

To evaluate these, we conducted an independent search in ScienceDirect, restricting both searches to the *Journal of Strategic Information Systems*. Since Elsevier deposits this journal's metadata with Crossref, we expected comparable coverage.

ScienceDirect returned 26 records, including three that were missing from the QuEALS results.

We investigated these discrepancies.

Two records contained *strategies* rather than *strategy* or *strategic*. ScienceDirect apparently applies a different stemming logic, but these records do not match our specified query. So these are not errors in QuEALS.

The third record did match the query, but only because ScienceDirect indexed a subtitle containing the relevant term. That subtitle was missing from the Crossref metadata. So this was a difference in the underlying data, not in query processing.

**After accounting for these differences, we found no false negatives either.** All records that should have been retrieved based on Crossref's available metadata and our specified query were correctly identified by QuEALS."




## Evaluation: Performance KS: 2 min

## Communication GW: 3 min

"So, beyond our implementation for Crossref, what are the broader contributions?

**First, we contribute a general design approach based on independent query emulation layers.** Rather than waiting for database providers to implement missing capabilities, we can introduce an additional processing layer between search APIs and literature review tools.

We've demonstrated this for Boolean queries in Crossref, but the approach could also be extended to other capabilities and APIs. **This allows researchers and methodologists to take a more active role in advancing research infrastructure.**

**Second, we aim to facilitate adoption and further development.**

We've published the general design as pseudocode, made our implementation openly available, and communicated our findings through developer communities, including the Crossref forums.

We're also integrating QuEALS into a broader ecosystem of open-source tools. It builds on our JOSS-reviewed *SearchQuery* library and will become part of a search execution framework, connecting to downstream components such as *bibliography-io* and the broader CoLRev ecosystem.

**Finally, this opens up opportunities for AI-augmented and living literature reviews.**

For example, AI agents could help formulate queries and suggest additional search terms, while deterministic components like QuEALS ensure reliable and reproducible execution.

Combined with downstream tools for screening and synthesis, this could enable more iterative searches and regularly updated literature reviews.

**The broader vision is to extend existing research infrastructure through open, reusable components developed by the research community.**"

## Summary and outlook

"So, to conclude, **our main message is that we can overcome selected limitations of academic search APIs without having to change the underlying infrastructure.**

With QuEALS, we've demonstrated this for nested Boolean queries in Crossref. And we hope this encourages further work in this area.

And there there is still plenty of work to do.
These may be some of the issues we may consider:

First, which search capabilities should we prioritize next?
Second, should we aim for comprehensive searches across the entire Crossref corpus, or focus on more targeted disciplinary and journal scopes?
And third, what role should AI agents play in these workflows?

You can find the paper and related materials through the QR code. We'd be very happy to continue the discussion online or at the conference.

Thank you very much."








TODO: focus on local approaches, more active role of methodologists

-> which features should be devloped next? -> capabilities or additional APIs (or processing pipeline?)


-> note that the search-query library offers new possibilities to validate, translate, improve, automate queries. this paper is one application - several more are in the pipeline.
->generally: prefer APIs, compensate capability gaps through emulation layers (avoiding the cost of operating and maintaining databases), enable new forms of searches (highly iterative, LLM-driven)

mention visions for living reviews (accelerating, keeping up with growing research output)
-> also highlight integration with other tools (e.g., asreview for screening)


-> look forward to discussion at ICIS and "other channels (before/after)"