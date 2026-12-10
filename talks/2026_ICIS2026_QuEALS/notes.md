
<!--
# Presentation notes (target: 20 min)

- [Guidelines](https://icis2026.aisconferences.org/wp-content/uploads/2026/11/REVIEW_-ICIS-2026-Session-Chair-Presenter-Guide.docx-1.pdf)
- Target presentation time: 20 min
- TODO/TBD:  short demonstration the working artifact
-->

# 1. Problem — GW (~5:00)

Hello everyone. We're pleased to share our research on *Advancing Literature Review Automation through API-Based Searches: Design of an Independent Emulator*. This is a student paper by Anna Geßler and Karl Schnickmann. And my name is Gerit Wagner.

<!--
**Slide: Literature searches as an automation bottleneck**  
**Purpose:** Move from a familiar literature-review workflow to the more general design challenge: can we improve search functionality without controlling the underlying infrastructure?
-->

## Literature search remains a bottleneck ( 1 min )

- When we conduct literature reviews, one of the recurring bottlenecks is the literature search itself. Think about a fairly typical workflow: we navigate to a database interface, perhaps Web of Science or EBSCOhost. We enter our search query, select filters, export the results, and then import these records into our literature review software.

- And this is rarely a one-time operation. We might revise the search query or reviewers ask us to update the search. Each time, we have to repeat many of these manual steps.

- Many of those tasks are repetitive and do not really benefit from human judgment. So, **when we think about automating literature reviews, this is a natural starting point**: automating routine search operations while allowing researchers to focus on tasks where their expertise adds value, like the search query formulation or supervising the process.

[Gesture to the conventional web-interface workflow in the context figure. Don't spend time explaining every box.]

## APIs are promising, especially Crossref ( 1 min )

- A promising alternative is to conduct these searches through application programming interfaces, or APIs. **Instead of manually navigating a website**, software can submit requests, retrieve metadata, and directly integrate results into an automated literature review pipeline.

- This also an area where **Information Systems research is making contributions**. Recent tools, including permusearch, LitBaskets and LitSonar, demonstrate how APIs can support more systematic and iterative literature searches.

- One particularly **promising source is Crossref**. So with every paper that has a DOI, the publisher sends the metadata to Crossref. This means that Crossref has over 190 million records - a very large, interdisciplinary database. And importantly, its metadata can be reused and shared openly.

- This is a **key difference compared to proprietary databases** like Web of Science or Scopus, where restrictions on redistributing search result exports limit what we can publish and share with other researchers.

{{< pagebreak >}}

## The gap: APIs do not necessarily support academic queries (1min)

- But there's a catch. **Having an API does not automatically mean that we can execute the search queries** we actually need for a literature review.

- For example, we typically combine different terms for the same concept with OR, and different concepts with AND. And there may be other requirements, like filters, wildcards or proximity operators.

- Crossref's API does not natively support these structured Boolean queries. It provides useful retrieval capabilities, but we cannot simply submit an arbitrary nested AND/OR query and expect the API to execute its logic.

- And Crossref is **not an isolated case. Gusenbauer and Haddaway** examined 28 academic search systems and found substantial limitations in their support for Boolean searching. So there is a broader **mismatch between the requirements of rigorous literature searches and the functionality that search infrastructure provides**.

## Why relying on providers is insufficient ( 1 min )

- Now, how has the research community typically responded to such limitations? Often, by identifying missing requirements and **calling on database providers to improve their systems**. But it also makes methodological innovation dependent on the providers' resources and priorities.

- Crossref offers a striking example. Researchers and developers have **repeatedly asked for Boolean query support** in its community discussions. Some of these requests date back several years, almost a decade. There have been responses and discussions, but the functionality we need has not yet been implemented.

## Reframe as a design opportunity ( 1 min )

- The point is **not to criticize Crossref**. But, in our view, it **raises a more general and interesting design question**. When our research methods depend on infrastructure that we don't control, do we simply have to accept that as a limitation? Or can we develop complementary components that address those limitations independently?

- We certainly don't want to build another Crossref. It is a fantastic open resource and one that requires a lot of effort to curate.

- But perhaps there is a middle ground: **we continue to use existing APIs, while implementing selected search capabilities locally, outside the provider's system**. That would allow methodologists and tool developers to **take a more active role in advancing** the tools that better integrate API searches into our literature review software.

- This is the opportunity we're exploring: not the replacement of APIs and data provider, but independence in how we process and execute queries.

{{< pagebreak >}}

# 2. Objective — GW (~1:00)

## Research question

- Our broad research question is therefore: **How can limitations of APIs be overcome without relying on search-system providers?**

- More specifically, we investigate **whether we can emulate search functionality outside the API, while continuing to use the provider's infrastructure** for retrieving records. We take a design science approach and develop QuEALS — Query Emulation for Academic Literature Searches — to explore this possibility.

## Requirements, scope, and transition

- Of course, academic literature searches involve more than one requirement: Boolean operators, nested queries, exact phrases, search fields, proximity operators, and wildcards, among others.

- In this study, we deliberately focus on an important subset: nested Boolean AND and OR, together with exact term matching, implemented for the Crossref API. Other capabilities, including NOT and proximity operators, remain outside our present scope.

- Karl will now explain how we designed and implemented this independent emulation layer.

# Design & Develompent KS: 4 min

Includes demonstration

{{< pagebreak >}}

# 3. Evaluation: Errors GW : 3 min

- Let me briefly walk you through our evaluation of errors.

- We used a number of queries in the evaluation, but I will use this eample query for now. It, combines *strategy* OR *strategic* as the first concept block, and *technology* OR *digital* as the second, connected by AND.

- Now, among all records available in Crossref, some match this query and others don't. When we use QuEALS to emulate the query, two types of errors could occur.

- First, **false positives**: records we retrieve that do not actually match the query. Second, **false negatives**: records that match the query but are missed by QuEALS.

- Let's start with false positives.
  Here, the evaluation is relatively straightforward: we examine all retrieved records and check whether they satisfy the query.

- Since we're dealing with more than 11,000 records for the example query, we automated this validation using our *search-query* library, which parses the query and evaluates each record programmatically.

- **The result: zero false positives**, both for this query and the other queries we tested.

- Now, false negatives are more challenging because, by definition, we're looking for records we haven't retrieved.
- To evaluate these, we compare the Crossref/Queals results with a database that should have the same data. ScienceDirect, restricting both searches to the *Journal of Strategic Information Systems*. Since Elsevier deposits this journal's metadata with Crossref, we expected comparable coverage.

- ScienceDirect returned 26 records, including three that were missing from the QuEALS results.

- We investigated these discrepancies.
  Two records contained *strategies* rather than *strategy* or *strategic*. ScienceDirect apparently applies a different stemming logic, but these records do not match our specified query. So these are not errors in QuEALS.

- The third record did match the query, but only because ScienceDirect indexed a subtitle containing the relevant term. That subtitle was missing from the Crossref metadata. So this was a difference in the underlying data, not in query processing.

- **After accounting for these differences, we found no false negatives either.** All records that should have been retrieved based on Crossref's available metadata and our specified query were correctly identified by QuEALS.

# Evaluation: Performance KS: 2 min

{{< pagebreak >}}

# 4. Communication GW: 3 min

So, what are the contributions to Crossref searches and more broadly to the automation of literature searches?

- **First, we contribute a general design approach based on independent query emulation layers.** A key insight is that we don't have to wait for database providers to implement missing capabilities. Instead, we can introduce an additional processing layer between search APIs and our local tools. That allows us to play a more active role and shape the development of research infrastructure and literature review software.
  We've demonstrated this for Boolean queries in Crossref, but the approach could also be extended to other capabilities and APIs.

- **Second, we aim to facilitate adoption and further development.**
  We've published the general design as pseudocode, made our implementation openly available, and communicated our findings through developer communities, including the Crossref forums.
  We're also integrating QuEALS into a broader ecosystem of open-source tools. It builds on our *SearchQuery* library, which was peer reviewed and published earlier this year. And it will become part of a search execution framework, connecting to components such as *bibliography-io* and the broader CoLRev ecosystem.

- **Third, considering the advancement of lit review methods more broadly, this opens up opportunities for AI-augmented and living literature reviews.**
  For example, agents could help formulate queries and suggest additional search terms, while deterministic components like QuEALS ensure reliable and reproducible execution.
  Combined with downstream tools for screening and synthesis, this could enable more iterative searches and regularly updated literature reviews.

{{< pagebreak >}}

# 5. Summary and outlook

So, to conclude, **our main message is that we can overcome selected limitations of academic search APIs without having to change the underlying infrastructure.**

With QuEALS, we've demonstrated this for nested Boolean queries in Crossref. And we hope this encourages further work in this area.

And there there is still plenty of work to do.
These may be some of the issues we may consider:

- First, **which search capabilities** should we prioritize next?
- Second, should we aim for **comprehensive searches** across the entire Crossref corpus, or focus on **more targeted disciplinary and interdisciplinary scopes**?
- And third, **what role should AI agents play** in these workflows?

You can find the paper and related materials through the QR code. Now, we look forward to the discussion and your reactions to our work. And we will also be available afterwards to continue the conversation.

Thank you very much.
