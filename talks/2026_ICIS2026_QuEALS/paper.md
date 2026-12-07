---
author: Geßler, Anna and Schnickmann, Karl and Wagner, Gerit
figPrefix: Figure
header-includes:
- \usepackage{amssymb}
- \usepackage{pifont}
link-citations: false
bibliography: references.bib
csl: ../../assets/apa.csl
crossref:
  ref-hyperlink: false
project:
  abbreviation: beals
  manuscriptrepository: git@github.com:digital-work-lab/beals.git
tblPrefix: Table
title: 'Advancing Literature Review Automation through API-Based Searches: Design of an Independent Emulator'
---

**_Abstract_**

The automation of literature search execution is becoming increasingly important as publication volumes grow and AI-based, agentic systems augment academic search activities.
However, some Application Programming Interfaces (APIs) lack support for academic search queries consisting of nested subqueries and Boolean operators.
This constraint complicates systematic and reproducible searches, increases manual effort, and decreases search efficiency.
To resolve this issue, we present the Query Emulation for Academic Literature Searches (QuEALS) technique, which allows researchers to conduct automated API-based searches with academic search queries even when APIs do not support them natively.
This approach works by recursively processing the query, retrieving literature from the API, and filtering the results for subqueries.
We followed a Design Science Research approach to design, implement, and evaluate QuEALS.
The prototype was implemented and evaluated for *Crossref*, which offers one of the most comprehensive and open research APIs, but lacks support for academic search queries.

<!--
The findings indicate that QuEALS improves search flexibility, lowers manual operations, and enables automated literature retrieval.
-->

**Keywords**: Literature review, automation, APIs, design science research.

# Introduction

The automation of literature searches increasingly depends on APIs that can execute academic search queries reliably and reproducibly.
Growing publication volumes have intensified the challenge of efficiently identifying relevant research [@larsen_understanding_2019], while the Information Systems discourse increasingly considers AI-based and agentic approaches to augmenting and automating literature reviews [e.g., @WagnerLukyanenkoParEtAl2022; @WagnerPresterMousaviEtAl2026].
Because literature reviews commonly rely on systematic database searches, efficient and reproducible execution of search queries is a central requirement [@GusenbauerHaddaway2021; @velez-estevez_new_2023; @hiebl_sample_2023].
In increasingly automated workflows, this execution depends critically on Application Programming Interfaces (APIs): local literature review software, web-based tools, and AI-based agents rely on APIs to submit queries, retrieve records, and integrate search results into subsequent processing steps [e.g., @WagnerPrester2024; @zwanenburg2023permusearch; @WangBoellCiriello2026].
Consequently, the capabilities of academic search APIs determine which forms of literature-search automation are feasible in practice.

<!--
Efforts to collect and critically review prior research are increasingly important to the academic enterprise and its collective pursuit of knowledge accumulation, but they are also challenged by the vast number of papers available in common databases and the rapid growth in publication output [@larsen_understanding_2019].
In the extensive Information Systems discourse on the AI-based augmentation and automation of literature reviews [e.g., @WagnerLukyanenkoParEtAl2022; @WagnerPresterMousaviEtAl2026], scholars have repeatedly drawn attention to the challenges of efficient literature searches [@larsen_understanding_2019;@al-zubidy_identification_2019;@WagnerLukyanenkoParEtAl2022 @slaughter_enabling_2015 
In this context, academic literature reviews almost invariably involve systematic searches across databases in the systematic search phase, which are essential to efficiency, scalability and reproducibility [@GusenbauerHaddaway2021].
This search technique depends on an efficient execution of academic literature search queries [@velez-estevez_new_2023;@hiebl_sample_2023].

 - Academic LRs involve the deliberate retreival and analysis of research papers across databases / multiple databases are needed for conducting comprehensive literature reviews, as no single academic search system has perfect coverage [@velez-estevez_new_2023].
- fact that most researchers use digital databases and nested Boolean operators [@hiebl_sample_2023].

As a critical component of any research project, literature reviews serve to consolidate existing knowledge on a topic and provide researchers with a basis for grounding their research in established literature as well as for assessing areas for new studies [@al-zubidy_identification_2019].
Researchers conduct literature reviews for various purposes, for acquiring background information, to address practical questions, or to establish a solid common ground for all researchers interested in a particular topic [@okoli_guide_2010].

In this context, the ability to efficiently and reliably run nested Boolean search queries is of paramount importance.

- Literature reviews take great effort to conduct, and especially the search process is very time-consuming, with researchers facing many barriers, such as adapting search strings manually to different syntax requirements [@al-zubidy_identification_2019].
- According to @jonnalagadda_automating_2015, the inefficiencies of current search mechanisms impose considerable cognitive and time burdens, which are incompatible with high workloads.
- Automating literature searches is not just a matter of convenience; it is increasingly a necessity, especially for researchers maintaining "living" systematic reviews that require constant updates with new evidence [@slaughter_enabling_2015].

- Therefore, full automation of literature review searches is highly needed, but there are still many problems preventing it (**VAGUE**). 

While the current discourse focuses primarily on the increasing automation and AI-based, agentic augmentation of the literature review process—particularly in the search phase—a less visible but critical insight is that Application Programming Interfaces (APIs) effectively determine which forms of such automation and augmentation are feasible in practice.
This applies to local literature review software [e.g., @WagnerPrester2024;@zwanenburg2023permusearch], web-based tools [e.g., @WangBoellCiriello2026] and AI-based agentic tools (e.g., *Undermind*, *OTTO-SR*, or *PaperQA2*).
APIs benefit the literature review process because they allow tools to automate activities like entering search queries, retrieving batches of results, checking completeness of results, creating coverage reports or performing format conversion.
Such API capabilities are a suitable complement and replacement to the use of web interfaces in traditional literature review setups, where researchers conduct these activities manually, creating friction, inefficiency, and potential for errors.
-->

<!-- These API capabilities are essential for automating literature searches and integrating the retrieval of search results into literature review software. -->

Many academic search APIs cannot execute the nested Boolean queries required for systematic literature searches.
Such queries typically combine search terms and fields using Boolean operators such as *AND*, *OR*, and *NOT*, often within nested subqueries [@MacfarlaneRussellRoseShokraneh2022].
Yet insufficient support for these query structures remains a major shortcoming of prominent search systems [@gusenbauer_which_2020] and is also found in APIs such as *Crossref*, *CiteSeerX*, and *DBLP* [@li_academic_2022].
This limitation is particularly consequential for *Crossref*: its large, cross-disciplinary corpus and openly reusable metadata make it an especially promising foundation for literature searches because, unlike many proprietary search systems, retrieved metadata can be openly reported, shared, and reused without comparable redistribution restrictions.
This creates important opportunities for transparent and reproducible literature-search workflows that its limited query functionality currently constrains.

<!--
Despite their central role in enabling automated search workflows, many search system APIs lack support for academic literature search queries, and thereby fail to meet a core requirement for efficient and reproducible literature searches.
In line with prior work [@MacfarlaneRussellRoseShokraneh2022], academic literature search queries are specified as a set of search terms, implicitly or explicitly qualified by search fields, connected by operators, such as Boolean *AND*, *OR*, or *NOT* operators, and potentially arranged in nested query structures (sub-queries).
These basic elements can be extended by additional operators, such as *NEAR* or *WITHIN*, filters, or other database-specific functionality, such as smart search-term expansion or the support of curated taxonomies.
However, despite a growing consensus related to the requirements for search systems, many search system providers continue to neglect essential requirements related to academic literature queries in the development search interfaces.
    While some search system providers, such as the providers of PubMed, offer full support for nested Boolean queries, many APIs for academic search systems lack critical capabilities.
This also applies to the APIs of cross-disciplinary databases, such as *Crossref*, or databases catering to Information Systems or Computer Science scholars, such as the *AIS eLibrary*, *CiteSeerX*, and *DBLP* [@li_academic_2022].
This aligns with the findings of @gusenbauer_which_2020, who identified insufficient support of nested Boolean queries as the most significant shortcoming across many prominent search systems.
Similarly, @li_academic_2022 highlight the lack of fully-featured APIs as a major challenge.
The continued neglect of providers of these requirements often renders their search systems and APIs unusable for academic literature reviews [@gusenbauer_which_2020;@li_academic_2022].

Because systematic and reproducible searches rely on nested Boolean logic, the absence of this capability effectively prevents the use of these APIs for rigorous literature reviews.

However, many search system providers continue to neglect essential requirements related to nested Boolean queries in the development of API capabilities.
     These API capabilities are essential for automating literature searches and integrating the retrieval of search results into literature review software.
APIs benefit the literature review process because they can automate activities like entering search queries, retrieving batches of results, checking completeness of results, creating coverage reports or performing format conversion.
Such API capabilities are a suitable complement and replacement to the use of web interfaces in traditional literature review setups, where researchers typically conduct these activities manually, creating friction, inefficiency, and errors.
While some search system providers, such as the providers of PubMed, offer full support for nested Boolean queries, many APIs for academic search systems lack critical capabilities.

     (search execution, retrieval, conversion, ingestion, ...)

    - To overcome these barriers, researchers are increasingly using semi-automated approaches to accelerate the literature review process and to save time [@van_dinter_automation_2021; @shakeel_automated_2018].
    - However, the semi-automated search approaches typically rely on manual search operations like using the web interfaces of academic search systems [@li_academic_2022].
    - Full automation of literature review searches is needed to conduct more efficient and transparent literature reviews.
    - Importance of the full automation of literature reviews [@shakeel_automated_2018, p. 21].

This includes the APIs of cross-disciplinary databases, such as *Crossref*, or databases catering to Information Systems or Computer Science scholars, such as the AIS eLibrary, CiteSeerX, and DBLP [@li_academic_2022].

 , including the “Limited possibility to crawl libraries to retrieve results”
- Some providers offer APIs that can be used to automate literature searching in addition to their web interfaces, but others do not provide APIs or have very limited APIs [@shakeel_automated_2018].

This limitation is particularly consequential in the case of *Crossref*, which represents a central pillar of the global research infrastructure and one of the most promising yet underutilized foundations for open, interdisciplinary, and reproducible literature searches.
*Crossref*’s position as the official DOI registration agency, which maintains a vast, cross-disciplinary corpus of over 180 million records, makes it a uniquely important candidate for a universal, programmatic search layer.
Crucially, its open metadata model distinguishes it from proprietary alternatives, including general databases such as *Web of Science* and *EBSCO*, discipline-specific digital libraries such as *ACM Digital Library*, *IEEE Xplore*, or *AIS eLibrary*, as well as API-based platforms like *Scopus*, all of which impose varying degrees of restrictions on data access, redistribution, or reproducibility.
In contrast, *Crossref*’s openly reusable metadata would enable transparent reporting, shareable datasets, and fully reproducible literature search pipelines.
Despite its critical role, there is a persistent misalignment between the needs of the research community and the platform’s capabilities: requests for support of (nested) Boolean queries have remained unresolved for over a decade[^2][^4][^6], with responses ranging from non-action and ad hoc workarounds to explicit indications that such functionality will not be implemented.
These responses fall short of the structured, expressive query interfaces required for efficient and reproducible searches, and they effectively limit the usability of *Crossref*’s otherwise highly valuable infrastructure for literature review workflows.
Addressing its current lack of support for academic literature search queries—particularly support for nested Boolean logic—could therefore enable the development of scalable, AI-augmented, and openly reproducible literature review tools.


This limitation is particularly consequential in the case of *Crossref*, which arguably represents one of the most promising but currently underutilized infrastructure for open, interdisciplinary, and reproducible literature searches.

- repeated user requests/no nested query support: persistent misalignment with research needs (providers do not seem to be willing to change/lack resources); the user community has requested support for Boolean queries repeatedly, but it has not yet been implemented[^2][^4].
   [@CrossrefComunity].
- central infrastructure (DOI registration, interdisciplinary coverage, primary candidate for a universal, open search layer); the official repository for metadata registered with DOIs, holding 182 million records
- open science enabler (open metadata/shareable results/reproducible pipelines vs. other options like web of science/Scopus: restricted outputs, no redistribution, limits on open datasets and reproduciblity of literature reviews); it would also allow for transparent reporting of full search results (unlike proprietary databases like web of science); unlike common general databases like Web of Science and EBSCO, discipline-specific databases like AIS eLibrary, ACM digital library, IEEE Access, or popular APIs like Scopus, all *Crossref* metadata is "open and available for reuse without restriction" (https://www.crossref.org/services/metadata-retrieval). As such, compensating for the missing search functionality would be an important step towards building the infrastructure for AI-augmented and automated literature reviews, which make their data openly accessible, reproducible, and reusable [refs].

In the specific case of *Crossref* -- the official repository for metadata registered with DOIs, holding 175 million records --, the user community has requested support for Boolean queries repeatedly, but it has not yet been implemented[^2][^4].
        [@CrossrefComunity].
This aligns with the findings of @gusenbauer_which_2020, who identified insufficient support of nested Boolean queries as the most significant shortcoming across many prominent search systems.
Similarly, @li_academic_2022 highlight the lack of fully-featured APIs as a major challenge.
The continued neglect of providers of these requirements often renders their search systems and APIs unusable for academic literature reviews [@gusenbauer_which_2020;@li_academic_2022].
-->

<!--
    - Many challenges, such as inconsistent search fields, syntax differences between search systems, and limited tool support, remain [@shakeel_automated_2018; @al-zubidy_identification_2019].
3    - This lack of fully-featured APIs [@li_academic_2022] is a major challenge for researchers.

- Aligns with a more general challenge (noted by Gusenbauer, Singh, ...): prior research has repeatedly pointed out critical challenges in search systems.

    - Widely used search systems such as Google Scholar do not provide the option of using Boolean operators [@gusenbauer_which_2020].
    - Many search systems have issues in correctly processing Boolean operators, even though it is one of the most effective search methods [@gusenbauer_which_2020].
    - Currently, these limitations of search systems still prevent researchers from fully automating their literature searches, even though it is a necessity for conducting up-to-date reviews and would lead to enormous time and cost savings [@al-zubidy_identification_2019].

Especially in fields like medicine, living reviews with automated searches would lead to quicker systematic synthesis of the most recent findings [@jonnalagadda_automating_2015].

 - "4.1 Inconsistent search models and query options of digital libraries; 4.2 Limited possibility to crawl libraries to retrieve results; 4.3 Limited access to bibliographic information of articles; 4.4 Conditional access to full texts of research articles; 4.5 Inconsistencies when exporting search results from digital libraries; and 4.6 Differences in the formatting (i.e., author names)." [@shakeel_automated_2018]

- Systematic literature review searches "still lack[] automation for small tasks like converting the search string syntax to the appropriate format(s) for each digital library, importing/exporting studies in a standardized format, and recommending synonyms to create more comprehensive search strings.
The benefits provided by these features in terms of **overall cost reduction for performing SLRs will outweigh the cost of implementing them**."[@al-zubidy_identification_2019, p. 163].

Therefore, as automation is highly necessary in literature searches, but not all search sources offer the possibility for researchers to automatically retrieve literature via an API, this lack of "Fully-featured APIs" [@li_academic_2022, p. 6] is a major challenge for researchers.

- "It is striking that half the search systems we examined have at least some issues with Boolean queries.
This is particularly unfortunate because Boolean searching is effective, especially for systematic search strategies: “medical research indicates that expert searching based on Boolean systems is still the most effective method [of searching].”(26, p1570)" [@gusenbauer_which_2020]

"Considering the obtained results, there is no single API that gathers all the information needed to perform any bibliometric analysis." [@velez-estevez_new_2023]

"The design of digital libraries has to take into consideration users’ preferences, experience, and knowledge structure.
It seems impossible to design a one-size-fits-all digital library to satisfy all types of user needs." @xie_users_2008

The prevailing emphasis on GUI‐based workflows and recent LLM-driven features, at the expense of robust, automated support for nested Boolean querying, may compromise evidence synthesis and the cumulative development of research by reducing the completeness, transparency, and reproducibility of retrieval.

- Inconsistent handling of Boolean nesting by APIs force searches into web interfaces, where execution is slow, non-scalable, and difficult to reproduce across teams and time.
- Manual operations introduce variability and errors at multiple points—query entry, field selection, filter toggling, export steps—producing inconsistent retrieval even for the “same” search.
- Frictions propagate concrete errors: misinterpreted operators (AND/OR/NOT nesting), truncated results or page-limited exports, and poor metadata handling and duplicate resolution when results are stitched across databases.
- Provenance suffers: fragmented logs, missing timestamps and query versions, and opaque transformations fracture audit trails, weakening transparency and hindering updates.
- Strategic drift among providers: agendas increasingly prioritize monetizable LLM-based summary and “chat over literature” features, while core retrieval capabilities—robust, Boolean-competent APIs—languish.
- This infrastructure misfit biases knowledge accumulation toward what is convenient to fetch rather than what rigorous review demands, eroding completeness, timeliness, and reproducibility.

- The automation of systematic literature searching is of considerable importance to researchers across fields of study and will be even more critical in the future [@van_dinter_automation_2021].

- Consequently, there still exists a significant gap between what researchers need and what academic search engines already offer [@li_academic_2022].
- It is uncertain whether the developers of these search engines are aware of this continuing problem [@li_academic_2022].

- To increase the efficiency of literature searches, researchers should be able to rely on automated execution instead of manual retrieval from the web interfaces of academic search systems.


    We aim to overcome the barriers of APIs that are not fully featured, focusing on the support of nested Boolean operators, as they are crucial to performing effective literature searches.
    To overcome these issues, new tool support is needed [@al-zubidy_identification_2019], wherefore we developed a prototype as a new solution that works autonomously and locally.

    Whereas automating the Academic Literature Review process is highly needed now and even more in the future due to the immense amounts of publications, full automation is still not feasible, as mentioned in the previous chapters.
    About 85% of problems in the search process are caused by the search systems, which leads to a demand for new tools to overcome these issues [@al-zubidy_identification_2019].

    @al-zubidy_identification_2019 classify these issues of the Academic Literature Review search process into the following problem categories:

    - **P1:** Problems with building and manipulating the search string
    - **P2:** Problems with web interfaces, including interfaces, displaying results, guidelines, and filters
    - **P3:** Problems with the search system back-ends, including syntax, algorithms, rules, and optimization
    - **P4:** Problems with a lack of tool support to automate the searching process [@al-zubidy_identification_2019, p. 151]

    These problems that are often linked to search systems, which hinder the automation of steps of the literature search process and make it time-consuming.
    The BEALS technique addresses issues in the classes P2 and P4, as it provides a technique to automate the search process for APIs that currently lack Boolean operator support.
    Furthermore, the researchers no longer depend on the web interfaces of the search systems when using BEALS.
    By using a standardised Python query object as a structure for search queries, BEALS also simplifies problems in the class P1.
    The query object does not have to be adapted to different database syntaxes because it uses a standardised format.


    Whereas most APIs still lack necessary features for achieving full automation in the literature review search process, the rapid growth of academic publications increases the need for researchers to fully automate this process [@li_reproducible_2023].
    According to @van_dinter_automation_2021, most researchers aim to reduce their costs and to accelerate the review process by automating parts of the Academic Literature Review process.
    Furthermore, literature reviews cannot only be very expensive, but conducting them can also be very time-consuming [@al-zubidy_identification_2019].
    The huge time effort of academic reviews was underlined by a study from @allen_estimating_1999 that pointed out that it took an average of 1,139 hours to conduct various tasks in the literature review process.
    Additionally, @borah_analysis_2017 found out that the mean time that passes between registering and publishing the review takes 67.3 weeks.
    Therefore, besides cutting costs, one more objective of automating the Academic Literature Review process is reducing the amount of time it takes to conduct literature searches, while additionally increasing the comprehensiveness and precision of the search [@tsafnat_systematic_2014].
    Furthermore, the Academic Literature Review search process should be improved by increasing replicability and transparency and additionally minimising human errors in the search process, as many highly complex or repetitive steps will be automated [@haddaway_suggested_2022; @van_dinter_automation_2021].
-->
Existing work has largely treated missing query capabilities as shortcomings of academic search systems to be addressed by database owners and search-system providers [@gusenbauer_which_2020; @GusenbauerHaddaway2021; @li_academic_2022].
However, despite persistent demand for richer query functionality, these capabilities have remained unimplemented.
To the best of our knowledge, prior software for academic literature searches does not provide an independent query-processing layer that emulates capabilities missing from the underlying search system.
We therefore adopt a Design Science approach to develop an artifact that independently emulates nested Boolean *AND* and *OR* operations for APIs that do not support them natively.
Accordingly, our research question is: *How can limitations of APIs, such as the lack of full nested Boolean operator support, be overcome without relying on the cooperation of search system providers?*

Following a Design Science Research approach [@peffers_design_2007; @hevner_design_2004], we design and evaluate the Query Emulation for Academic Literature Searches (QuEALS) technique.
QuEALS provides an independent, deterministic query-processing layer that emulates nested AND and OR operations when these capabilities are not supported natively by an API.
We implement and evaluate the technique for the Crossref API.
QuEALS thereby contributes a mechanism for extending API-based literature-search execution without requiring changes to the underlying search system.
Rather than replacing AI-based or agentic approaches, it complements them by providing reliable execution of specified query semantics within automated and AI-augmented search workflows.

<!--
We followed a Design Science Research approach, as outlined by @peffers_design_2007 and @hevner_design_2004, to design and evaluate the Query Emulation for Academic Literature Searches (QuEALS) technique.
By developing QuEALS, we aim to make APIs such as those provided by *Crossref* usable within automated and AI-augmented research workflows by aligning their query capabilities with the requirements of academic literature searches.
In such workflows, QuEALS does not compete with AI-based or agentic approaches; rather, it provides a complementary deterministic execution layer that reliably executes specified query semantics when the underlying API lacks the required functionality.
We achieve this by providing an option with the QuEALS technique to rely on automated literature retrieval with nested Boolean operators, even if APIs do not support them natively.
Therefore, this technique enhances the automation of literature searches and can be easily adapted to researchers' needs and the limitations of APIs, which makes it highly flexible and easily integrable into literature review software.
We implemented the approach for the popular *Crossref* API;
a articular benefit of *Crossref*, compared to the currently more prevalent proprietary databases, is that its search results can be shared openly, thereby supporting transparency, reproducibility, and open science practices in literature search and review processes.
The findings of this paper contribute to the literature review methods toolkit by providing a scalable, independent solution that allows researchers to rely on fully automated literature retrieval.

The paper is structured as follows.
In the next section, we outline the foundations of academic literature searches.
We then present the research approach and the design science research methodology.
In section 4, we describe the design of the artifact and how it was implemented.
In doing so, we point out problems that arose during the implementation phase and how they were solved.
Furthermore, in section 5, we present the results of the evaluation with a focus on completeness and correctness.
In section 6, we discuss the results, limitations, implications, and future work.

 - Systematic literature review searches "still lack[] automation for small tasks like converting the search string syntax to the appropriate format(s) for each digital library, importing/exporting studies in a standardized format, and recommending synonyms to create more comprehensive search strings.
The benefits provided by these features in terms of overall cost reduction for performing SLRs will outweigh the cost of implementing them."[@al-zubidy_identification_2019, p. 163]. -->

<!-- - "Maintaining systematic reviews and clinical guidelines with the latest knowledge available involves having a notion of a "living publication" rather than a static document.
This approach to disseminate knowledge in a format that is easily consumed and shared is compatible with using semantic web technologies, linked data and ontologies.
The flow of knowledge from "downstream" (primary publications) to "upstream" (clinical guidelines and decision support systems) must be coordinated through innovative workflow tools.
In this position paper, we address the needs for specific semantic technologies to realize the "living systematic review" proposed by Elliott et al., [2] and the dynamic updating of guidelines proposed by Vandvik et al. [3].
The concept of "living" refers to enhancing the accuracy and utility of health evidence by developing persistent, dynamic digital publications that are easily adjustable and transportable.
Unlike other conceptualizations of "living documents" [4], the idea is not centered on the traditional paper-based structuring of scientific reports.
It concerns the dissemination of the living data and information (i.e.
the meta-analysis) that forms the basis of formally written frozen documents." [@slaughter_enabling_2015]

- "A critical barrier is that finding relevant information, which may be located in several documents, takes an amount of time and cognitive effort that is incompatible with the busy clinical workflow [69, 70].
Rapid systematic reviews using automation technologies will enable clinicians with up-to-date and systematic summaries of the latest evidence." [@jonnalagadda_automating_2015]


# Background

This chapter provides background information to establish a broad understanding of the topic and the existing literature.
The focus in this chapter is on the search phase of academic literature reviews and the different approaches for automating it.

 ## Academic literature reviews

In the academic context, literature reviews are conducted for different reasons, including the expansion of knowledge as well as the collection of specific information or the selection of relevant literature on a topic [@haddaway_suggested_2022].
As researchers' purposes for conducting literature reviews differ a lot, these reviews also exist in different forms. @okoli_guide_2010 differentiate between the three forms of literature reviews.
The first is a literature review as a theoretical background to establish a common ground on which the scholarly work can be built.
The next form is the paper literature review, which is similar to the first form but is more comprehensive and of particular interest for theses and dissertations.
The last form he mentions is the stand-alone literature review, which focuses solely on presenting and collecting research on the chosen subject [@okoli_guide_2010].
One widely used type of a stand-alone literature review is the systematic literature review, which is "conducted using a systematic, rigorous standard" [@okoli_guide_2010, p. 2].
In particular, this type of literature review is distinguished from others by the rigour of the literature review, especially in the search process [@al-zubidy_identification_2019].
Therefore, when conducting systematic literature reviews the following characteristics should be ensured in the review process: systematic, unbiased, explicit, transparent, comprehensive and reproducible [@GusenbauerHaddaway2021; @okoli_guide_2010].
Due to the complexity and rigorous standard of systematic reviews, conducting them often takes a huge amount of time and effort [@al-zubidy_identification_2019].
In addition to the forms of literature reviews mentioned above, other types such as meta-analyses exist [@gusenbauer_how_2025].
As those also include literature searches, we use the term (Academic) Literature Reviews in the following sections to include all forms.

When conducting literature reviews, the search process can be categorised into the search and the selection phase [@al-zubidy_identification_2019].
The search phase is the most crucial step in academic literature reviews because it builds the foundation for all following phases and decides the coverage of the review and therefore highly impacts the outcome of the review [@al-zubidy_identification_2019; @haddaway_suggested_2022; @li_reproducible_2023; @vom_brocke_standing_2015].
As this phase is crucial to the result of the review process and additionally one of the most complex and challenging steps of the Academic Literature Review process [@li_reproducible_2023], we focus on this phase in the following sections to further explain different search techniques and to highlight the objectives of automatic searching.


- "Based on an analysis of 37 literature reviews including meta-analyses, Allen and Olkin (1999) calculate that completing a systematic review takes an average of 1,139 hours (as cited in Petticrew & Roberts, 2006, p. 49)." [@vom_brocke_standing_2015]

- "According to Kitchenham 2007, two main stages can be distinguished in a literature review: the search phase and the selection phase.
The purpose of the search phase is to conduct a thorough and unbiased search guided by the research questions.
This step is crucial for ensuring that as many relevant studies as possible are identified, as issues arising at this stage can have a lasting impact on the entire review process.
In contrast, the selection phase involves critically evaluating the studies identified during the search to determine which ones provide evidence that directly addresses the research questions.
Both stages are essential, but particular emphasis is placed on the search phase due to its important role in shaping the success of the review "[@al-zubidy_identification_2019].

- "The literature search process is important because it determines the coverage of the literature review.
Just as surveys require the researcher to calculate sample sizes based on population, the literature search helps researchers define the boundaries in which their review is conducted and position it in the increasingly vast landscape of research publications." [@vom_brocke_standing_2015]

- "A particular aspect of systematic reviews, searching for candidate primary studies, has been identified as one of the most problematic parts of the whole review process [6].
Searching is the most crucial stage in the evidence dataflow [7] because the results of the search provide the foundation for the subsequent review." [@li_reproducible_2023]

- "Searching for information is arguably the most important step of any evidence synthesis, since it must be conducted in a way so as to maximise comprehensiveness and minimise bias in the returned set of final search results (Rethlefsen et al., 2021).” [@haddaway_suggested_2022] -->

# Foundations of Academic Literature Searches

Academic literature searches can be categorized as lookup, exploratory, or systematic searches [@GusenbauerHaddaway2021].
While lookup searches retrieve specific information, exploratory searches support broader investigation of a research area, and systematic searches follow predefined strategies to enable comprehensive, transparent, and reproducible retrieval.
Our work primarily applies to exploratory and systematic searches.
These searches may employ journal-driven, database-driven, seminal-work-driven, or combined techniques [@hiebl_sample_2023].
Among these, database searches are widely used and typically rely on keywords and structured search queries to retrieve literature from academic search systems [@al-zubidy_identification_2019; @prester_classifying_2021].
Accordingly, we focus on database searches and on the capabilities required for their systematic and increasingly automated execution.

<!--
Effective and efficient searching can be a complex endeavour and requires high levels of skills [@gusenbauer_which_2020].
Therefore, researchers employ various search strategies when identifying relevant studies for a systematic literature review [@vom_brocke_standing_2015].

Academic literature searches can be categorized into three main types: lookup searches, exploratory searches, and systematic searches [@GusenbauerHaddaway2021].
Lookup searches involve the retrieval of specific information, such as looking up a particular paper or citation.
Exploratory searches are broader and less structured, often used by researchers to familiarize themselves with a new topic or research area by discovering themes, trends, or potential gaps in the literature.
Systematic searches are characterized by a rigorous and methodical approach;
it involves predefined search strategies and criteria designed to ensure comprehensiveness, transparency, and reproducibility, which are essential for the reliability of systematic literature reviews [@GusenbauerHaddaway2021].
Our work primarily applies to systematic and exploratory searches.
-->

<!-- In the past, searching and collecting literature for the reviews consisted of travelling between libraries, whereas today researchers use the internet for quick retrieval of scholarly publications [@vom_brocke_standing_2015].
To classify the different strategies of gathering literature, @kruger_search_2020 distinguish three search strategies: *Automatic Search*, *Manual Search*, *Snowballing*.
These strategies can be applied using different search techniques, which determine how literature is systematically identified. -->

<!--
There are four primary search techniques commonly used in academic literature reviews: journal-driven, database-driven, seminal-work-driven (citation searches), and combined approaches [@hiebl_sample_2023].
The journal-driven approach involves focusing on specific academic journals that are highly relevant to the research topic.
This technique is useful for gaining insight into the core contributions within a particular field.
The database-driven approach relies on academic search platforms and databases to conduct searches using keywords and structured search strings. @haddaway_suggested_2022
The seminal-work-driven approach, on the other hand, starts with foundational studies and uses their references or citations to identify additional papers.
A combined approach integrates multiple techniques, which is often aimed to ensure a more comprehensive coverage [@hiebl_sample_2023].

Database searches are among the most widely used search techniques [@hiebl_sample_2023].
This method is particularly valued for its efficiency in accessing a large volume of academic literature [@hiebl_sample_2023]. @al-zubidy_identification_2019 and @prester_classifying_2021 emphasize that keyword-based searching in search systems is one of the most dominant strategies during the search phase of systematic literature reviews.
Given the widespread use of this technique, our work focuses specifically on database searches and on the capabilities of search systems required to support their systematic and increasingly automated execution.
-->

## Database Searches

Database searches comprise three phases: planning, conducting, and reporting [@gusenbauer_how_2025], which provide a higher-level structure for more detailed search activities [@CooperEtAl2018].
Planning concerns the development of the search strategy, conducting its operational execution, and reporting its transparent and reproducible documentation.
Our work focuses specifically on query execution within the conducting phase: translating a specified search strategy into database requests and retrieving the corresponding records.

Database queries typically combine keywords, search fields, Boolean or proximity operators, and parentheses for nested structures [@al-zubidy_identification_2019].
A common formulation strategy is the Building-Blocks approach, in which synonymous terms within concepts are connected by OR, while different concepts are combined with AND [@booth_unpacking_2008].
Such queries can become structurally complex and may require systematic variation during search design.

Recent Information Systems research has developed software to support this query formulation and variation.
For example, *permusearch* [@zwanenburg2023permusearch] generates permutations of search terms and scopes together with their expected yields, while *LitBaskets* [@WangBoellCiriello2026] examines query yields across different journal scopes.
These approaches illustrate how software can support the systematic exploration of alternative search strategies.
They do not, however, address limitations in the subsequent execution of specified queries by the underlying search systems, which is the focus of our work.

<!--
Database searches comprise three phases: planning, conducting, and reporting [@gusenbauer_how_2025].
These provide a higher-level structure for the more detailed stages and activities identified by @CooperEtAl2018.
Planning encompasses the preparation of the search, including defining its purpose and aims, assigning responsibilities, selecting appropriate databases, and developing the search strategy, such as the search query, synonyms, fields, and filters.
Conducting comprises the operational execution of the search, including searching the selected databases, retrieving and storing results, managing references, updating searches, logging search activities, and handling exceptions.
Reporting involves documenting and justifying the search process and its key decisions to make the search transparent and reproducible.
Within the phase of conducting database searches, we focus specifically on the execution of database queries: translating a specified search strategy into database requests and retrieving the corresponding results.

To retrieve results in a database search, researchers specify queries, which consist of keywords, search fields, Boolean operators, proximity operators, and parentheses to indicate nesting of queries [@al-zubidy_identification_2019].
In the process of devising search queries, the popular Building-Blocks approach involves identifying the main concepts of a research question, translating each into a separate set of synonymous search terms connected by *OR*, and then combining these concept blocks with *AND* [@booth_unpacking_2008].
    One example query that follows the building block structure was developed and executed by @gerwin_evaluation_2002, p. 942: *(performance OR schedules OR speed OR time) AND (projects OR sample OR teams OR tests) AND (product)*.
    This example illustrates how synonyms such as "time", "speed" and "schedule" are linked by the Boolean operator *OR* whereas the Boolean operator *AND* is used to combine different concepts [@gusenbauer_how_2025].
Prior work highlights that researchers devise increasingly complex queries [@scells_automatic_2019]; for instance, an analysis of 220 queries in the *searchRxiv* repository shows that queries, on average, are approx. 2,800 characters long, and feature 60 parentheses and 140 Boolean operators.
As the length and structural complexity of such queries increase, researchers face the challenge of refining and testing different versions to balance precision and recall [@gusenbauer_which_2020].

The capability to automatically test different query versions is particularly valuable for exploratory searches and systematic query design.
Especially in low-paradigm fields, such as Information Systems, relevant synonyms for a Building-Blocks search strategy cannot be retrieved from a taxonomy of curated subject headings (such as the *MeSH terms*).
Instead, researchers may iteratively expand queries by adding relevant synonyms to improve recall.
Conversely, when comprehensive queries retrieve too many irrelevant results, they may restrict queries to improve precision, for example by applying the Successive Fractions technique to iteratively remove keywords until adequate precision is achieved [@booth_unpacking_2008;@BoellCecezKecmanovic2014].
Recent work in Information Systems has approached such query variation procedures more systematically.
For instance, *permusearch* [@zwanenburg2023permusearch] provides researchers with 2-dimensional permutations of search terms (e.g., keywords, time scope, journal scope) along with the expected number of search results (yield).
Similarly, *LitBaskets* [@WangBoellCiriello2026] calculates the yield of queries depending on the scope of journals selected.
These examples, which mirror recent work in other disciplines [e.g., @scells2018generating], illustrate how software can support query formulation and variation by systematically exploring alternative search strategies.
They do not, however, address limitations in the subsequent execution of these queries by the underlying search systems.


The database search approach will be discussed in more detail below, as it is one of the most common search techniques [@hiebl_sample_2023; @vom_brocke_standing_2015].
In this approach, different academic search systems are searched for relevant literature using predefined keywords and nested Boolean queries [@al-zubidy_identification_2019].

### Literature Review Search Process

@carver_identifying_2013 outlined the following steps that the Academic Literature Review search process, with a database-driven search approach, includes:

1) Defining the Research Questions
2) Identifying Appropriate Keywords
3) Creating Search Strings
4) Searching the Databases
5) Selecting Appropriate Papers to Include in the Review
6) Extracting Data from the Papers
7) Assessing the Quality of the Papers [@carver_identifying_2013, p. 206]

Since searching the databases is one of the most time-consuming steps in conducting an Academic Literature Review, automating this process is essential [@carver_identifying_2013].
Furthermore, as building the search strings (step 3) and searching the digital libraries (step 4) are highly complex and prone to errors, the next sections will particularly focus on these two steps.


Search queries with nested Boolean operators enable researchers to identify the highest number of relevant publications in large databases by searching with a  maximal recall [@gusenbauer_which_2020].
Furthermore, they enable researchers to narrow or broaden their search results by adapting the search queries [@vom_brocke_standing_2015].
Therefore, different terms can be connected by Boolean operators into search queries to improve the search results [@vom_brocke_standing_2015].
It is crucial for building effective search queries to have a comprehensive understanding of the Boolean operators [@sampson_errors_2006].


<!-- For further clarification of the Boolean operators, we visualised the Boolean operators AND (for obtaining records that include both terms), OR (to obtain records that include at least one of the terms) and NOT (to obtain records that do not contain the term) in table @tab-operators [@sampson_errors_2006].

| Operator | Example search string | Results |
|:----:|:-----------------|:----------------:|
| AND | analytics AND "big data"     | ![\label{fig-and_query}](figures/and_query.png){width=30%}  |
| OR | analytics OR "big data"  | ![\label{fig-or_query}](figures/or_query.png){width=30%}     |
| NOT |   analytics AND NOT "big data"  | ![\label{fig-not_query}](figures/not_query.png){width=30%}     |
: Boolean operators \label{tab-operators} 

A key difficulty in following this approach is choosing an appropriate number of keywords, as narrowing the search by using too many concepts (with *AND* operators) lowers the amount of results, and broadening the search by including many different synonyms might lead to irrelevant results included [@gusenbauer_how_2025].
As @scells_automatic_2019 highlight, retrieving literature with Boolean operators enables researchers to enhance reproducibility of their searches by documenting the search queries and applied filters, as well as adapting the query to control how many results are retrieved.
Controlling the number of results can be achieved by choosing more specific terms to reduce the number of results or by choosing very broad terms to increase the number of results.
The number of results can also be controlled by choosing the number of synonyms and concepts included in the query [@gusenbauer_how_2025].
-->

## Modalities of Database Search Systems

Database searches can be conducted through web interfaces, web crawlers or scrapers, and APIs, which offer different levels of automation.
Web interfaces require substantial manual interaction, while crawlers and scrapers automate parts of this process but may be restricted by search providers and are vulnerable to interface changes [@gonzalez-toral_ranking-based_2019; @li_academic_2022; @shakeel_automated_2018].
API-based searches instead retrieve literature programmatically and provide a stronger basis for integrating search execution into automated review workflows [@haddaway_suggested_2022; @shakeel_automated_2018; @velez-estevez_new_2023].
However, their query functionality remains constrained by the capabilities of the underlying source.
For example, *Publish or Perish* enables searches across multiple academic data sources but inherits their respective query limitations.
QuEALS differs by implementing missing query-processing functionality outside the underlying search system.

<!--
Database searches can be conducted through three modalities, each offering a different level of automation.
Web interface searches require researchers to manually parametrize web interfaces of search systems (entering search queries, selecting databases, specifying filter constraints, selecting export formats, and the level of detail in the export files),
to retrieve results (iteratively exporting paged results), to document the search (the parameters, results, date of retrieval, versions of updated searches),
and to handle its ingestion (converting formats, merging search results, handling duplicates, keeping track of raw and primary record data) [cf. @kruger_search_2020].
    @haddaway_suggested_2022 
Although many of these activities could be automated, they are frequently conducted manually, which introduces inefficiencies into the literature review process.

As database searches pose many challenges for researchers, we will focus on different approaches to automating the literature search process in this section and will point out the objectives and limitations of automating literature searches.

Automation in literature searches can be categorized into different degrees, ranging from manual searches with no automation, to advanced automation, which aims to execute the entire search and filtering process with minimal human intervention.
Therefore, two main literature search approaches can be distinguished [@kruger_search_2020; @li_reproducible_2023] that are visualized in @fig-Literature_search_process:

1) *Manual search*
2) *Automated search*

![Literature search process](figures/Literature_search_process.png){#fig-Literature_search_process width=80%}

We will further elaborate on these two approaches in the following subsections, as they are important for classifying the QuEALS prototype in these different search approaches.

### Manual Search

The first approach is the manual search, which includes manual operations such as searching a list of journals manually or examining the references of a paper [@kruger_search_2020;@li_reproducible_2023].
For example, @gerwin_evaluation_2002 used different search methods, including a manual search where they hand-searched 15 journals in the field of management.
If the scope of the manual search is kept minimal, for instance by limiting it to only a few journals, this approach can take less effort than searching automatically, but nevertheless, each paper in those journals has to be evaluated manually [@kruger_search_2020].

The automated search is the most common approach in academic research [@kruger_search_2020].
This type of search speeds up the process of identifying vast amounts of potentially relevant papers, but it also results in large amounts of irrelevant papers being included in the search results, which have to be removed manually in the next step [@kruger_search_2020; @li_academic_2022].
However, if those approaches are conducted in the right way, automated searching can save time and furthermore improve the search's comprehensiveness and precision by quickly narrowing large datasets to the most relevant articles [@li_reproducible_2023].

The automated search approach can be further distinguished into three sub-approaches that use different ways to access the literature.
Firstly, literature can be accessed via its web Interface, secondly, by using a web crawling approach, and thirdly, by using an API.

However, even when conducting automated literature searches via web interfaces, so far, these searches still mostly rely on manual operations, for instance, adapting the search strings to the syntax requirements of the search system's web interface and then entering the search string into the search field and applying filters [@li_reproducible_2023].
But in contrast to the fully manual search approach, the search for literature in the databases is done automatically [@li_reproducible_2023].
This is the most prevalent literature search modality, which still poses many challenges for researchers and is not sufficient to fully automate the search phase.


Web crawler or scraper-based searches use software to interact with graphical web interfaces, automating user actions such as form submission and navigation [cf. @gonzalez-toral_ranking-based_2019]. 
    A second approach for automatically searching and extracting literature from search systems is the use of web crawlers/ web scrapers, as applied for example by @gonzalez-toral_ranking-based_2019.
@shakeel_automated_2018 explain that web crawling "is enabled through a web-bot – a simple program to analyze web pages – that searches for hyperlinks and organizes a series of page requests on these links" [@shakeel_automated_2018, p. 23].
However, web crawling is forbidden by many search systems, such as *ACM Digital Library*, and *IEEE Xplore* [@li_academic_2022; @shakeel_automated_2018], and frequent changes to their web interfaces can break crawler functionality.

API-based searches retrieve literature programmatically through dedicated interfaces, enabling effective integration with local search and review software and supporting high degrees of automation, with only query parametrization and execution requiring manual input [@haddaway_suggested_2022; @shakeel_automated_2018; @velez-estevez_new_2023].
As such, this modality has distinct advantages for the automation of literature search execution compared to manually operating database web interfaces.
For instance, online and AI-based literature review software such as *NestedKnowledge* and *Sysrev* rely on APIs to run literature searches.
Client software such as *Publish or Perish* similarly enables researchers to execute searches across multiple academic data sources.
However, the available query functionality remains dependent on the capabilities of the respective source.
QuEALS differs from these approaches by implementing missing query-processing functionality outside the underlying search system.


**However: to be useful for academic literature reviews, support of nested queries and Boolean operators.. - two categories:**

1)  APIs that fully support nested Boolean operators
2)  APIs that lack support of nested Boolean operators

The first category includes APIs that fully support searching with search queries that consist of nested Boolean operators.
These search systems like PubMed,  Scopus, or the Web of Science enable researchers to query selected databases by using their APIs.
The second category, therefore, includes APIs that offer no or limited support for Boolean operators, such as APIs from *Crossref* or DBLP [@gusenbauer_which_2020; @velez-estevez_new_2023].
This limits the search flexibility for researchers, wherefore they must adjust their search strategies.

**TODO: revise the following paragaph:**

However, due to the fact that their APIs are often not fully featured [@li_academic_2022], new tool support is needed to overcome those constraints.
In this paper, we focus on searching the selected databases with Boolean operators and therefore distinguish between two types of APIs:
Particularly, the lack of nested Boolean operators depicts a significant gap because it drastically lowers the precision, flexibility, and efficiency of literature searches.
Therefore, we developed the BEALS prototype that fills the gap of nested Boolean operator support for APIs in the second category by emulating the nested Boolean operators.
This new approach is depicted in Figure @fig-Literature_search_process and is referred to as BEALS.


The selection of suitable search systems plays a critical role for researchers when conducting literature reviews [@gusenbauer_which_2020].
Search systems are key resources for accessing scholarly publications like conference proceedings, journal articles, or books.
As @gusenbauer_which_2020 note, reviewers must carefully compare the functionalities offered by different search systems and their limitations.
He further states that researchers have to weigh fundamental aspects of academic literature reviews, particularly when it comes to balancing precision (identifying relevant results) and recall (capturing all relevant results) [@gusenbauer_which_2020].

 Search systems may vary significantly depending on their offered functionality and architecture.
For instance, Google Scholar is a crawler-based engine, whereas ProQuest and EBSCOhost are database providers, and SpringerLink and Wiley are publisher platforms [@gusenbauer_which_2020].
For including all different providers (e.g.
ACM Digital Library) and indexers (e.g.

To access search systems, researchers can typically choose between several methods such as utilizing the web interface or performing automated searches through its API [@kruger_search_2020].
These different approaches to retrieving literature from the search system have their respective advantages and limitations, depending on the platform's functionality and the user's needs.
The limitations include different syntax requirements in the web interfaces, varying support for search fields, restrictions on search string lengths or the number of Boolean operators permitted, and the accurate processing of search strings [@gusenbauer_which_2020; @li_academic_2022].
Google Scholar) for academic content, we will further use the term "search source" [@li_reproducible_2023, p. 1] in the following sections. -->

## The Role of Independent Emulators in Future Search Infrastructures
<!-- ## Toward Infrastructures for AI-Supported Literature Searches -->

<!-- Why  do we need it? -->
The need for independent emulators arises when scholarly APIs lack support for nested query structures or particular operators (Boolean or proximity).
Several important APIs, including *Crossref* and *DBLP*, lack support for nested Boolean queries [@gusenbauer_which_2020; @li_academic_2022; @velez-estevez_new_2023], thereby preventing their use for many systematic search strategies.
An instructive survey of @gusenbauer_which_2020 shows that issues with Boolean queries are a key limitation across contemporary search systems.
In line with *Cochrane*, *The Campbell Collaboration*, and *CEE* for systematic reviews, @gusenbauer_which_2020 highlight that support for (nested) Boolean queries is a necessary capability for search systems in the context of academic literature reviews.
Of the 28 search systems evaluated, 14 did not fully support Boolean queries, with APIs particularly affected.<!--
Specifically, the survey of 28 search systems, involving different modalities, showed that 14 systems did not fully support Boolean queries.
Particularly affected were APIs, such as *arXiv*, *CiteSeerX*, *DBLP*, *ERIC*, *Semantic Scholar* or *WorldCat*.
Some of these systems are decades old, and their providers have made limited efforts to eliminate these essential limitations.
These limitations currently render many search systems unsuitable for systematic literature searches.
This creates an opportunity for a distinct type of search software: independent query emulators that compensate for missing query-processing capabilities outside the academic search system. -->
These persistent limitations create an opportunity for independent query emulators that compensate for missing query-processing capabilities outside the academic search system.

<!-- Why are *independent* emulators needed?-->

With our work, we challenge the prevalent tacit assumption that deficiencies in scholarly search systems can only be addressed by the providers of these systems.
Prior research has frequently adopted such a provider-centric perspective, identifying missing capabilities as deficiencies of the underlying platforms and directing calls for improvement toward database owners and search-system providers [@gusenbauer_which_2020;@GusenbauerHaddaway2021;@li_academic_2022].
This makes improvements dependent on providers’ priorities and willingness to modify their systems, even when important requirements remain unimplemented for extended periods, as illustrated by the persistent lack of nested Boolean support in *Crossref*.
Independent emulators reduce dependency on provider-implemented search functionality by moving selected query-processing capabilities beyond the platform boundary and implementing them in external components.
They do not, however, eliminate dependency on the underlying retrieval infrastructure: access to records remains subject to API availability, rate limits, metadata consistency, and other provider-side constraints.
Thus, independence in this context refers to query processing rather than independence from the underlying search system.
This opens up a broader design space for literature search methods and infrastructures, in which new capabilities can be developed independently of the underlying platform providers.

<!--
In an evaluation of 28 search systems using 27 performance criteria, @gusenbauer_which_2020 highlighted that many platforms fail to meet the needs of researchers when they conduct systematic literature reviews.
Specifically, they identified that only 17 of these systems support Boolean operators in terms of the correctness of the results.
Overall, 14 of the 28 analysed search systems lacked essential features, including performance issues, interpreting Boolean search queries correctly, and the reproducibility of the search process [@gusenbauer_which_2020].
These gaps in functionality pose significant challenges for researchers aiming to conduct high-quality and reproducible reviews.

Our work on the BEALS prototype aims to fills the gap of nested Boolean operator support for APIs by emulating the nested Boolean operators.

Despite the limitations of search systems, searching databases is one of the most widely used search techniques [@hiebl_sample_2023].
When conducting academic literature reviews, the dominant strategy applied by researchers for searching these search systems is by using previous defined keywords and search queries, consisting of nested Boolean operators [@hiebl_sample_2023; @gusenbauer_how_2025; @vom_brocke_standing_2015].
For conducting efficient searches in these systems, it is important to understand how to use Boolean operators effectively and how to build comprehensive search strings to benefit from this form of searching [@okoli_guide_2010].
Therefore, the next section focuses on nested Boolean operators and how these search strings are built.

> **TODO : switch the automation axis in the Figure? - highly automated should be on top?**

![Database search modalities and automation](figures/Literature_search_process.png){#fig-Literature_search_process width=60%}
-->

<!-- How can it be used? -->
As such, independent emulators for academic search queries can enable a range of usage scenarios.
First, researchers can use emulators directly through local programming or graphical interfaces.
Second, third-party software, such as cloud-based literature review platforms, could integrate the same emulator modules to provide support for academic search queries through existing interfaces.
Finally, agentic AI systems may incorporate emulators in the form of command-line-based skills.
More generally, activities across the planning, conducting, and reporting phases of database searches may be delegated according to the capabilities they require.
During planning, LLM-based agents may be particularly suitable for activities that benefit from broad and creative language processing, such as identifying or refining synonyms, while domain experts remain important where substantive knowledge and scholarly judgment are required [@WagnerPresterMousaviEtAl2026].
By contrast, executing an already specified search strategy requires reliable and deterministic implementation of its query semantics.
While AI agents may, in principle, access APIs directly and attempt to emulate queries, independent emulator modules provide deterministic logic, can implement a reproducible procedure, and may require fewer computational resources at runtime.
Independent emulators and agentic systems can therefore serve complementary roles across the search process, with agents supporting planning and workflow orchestration, and deterministic components executing queries when the underlying API lacks the required functionality.
In conclusion, emulators can serve as an independent enhancement of existing search infrastructure that provides reusable search capabilities to researchers, review software, and agentic AI systems.

# Methodology

This paper followed the Design Science Research methodology, as outlined by @peffers_design_2007 and @hevner_design_2004.
The design of the QuEALS technique was driven by a problem-centered approach, focusing on addressing specific challenges in the automation of academic literature searches, particularly the lack of API support for nested Boolean queries.<!-- problem-centered approach: [@alvesson_generating_2011] ; ![DSR Process Model (@peffers_design_2007, p. 54)](figures/DSR_process.png){#fig-dsr width=80%} -->
In developing QuEALS as the central artifact, we followed the Design Science Research process outlined by @peffers_design_2007, iterating between design, development, and evaluation.
<!--
The process comprises the following six steps: (1) problem identification and motivation, (2) objectives of a solution, (3) design and development, (4) demonstration, (5) evaluation, and (6) communication [@peffers_design_2007, p.54].
We followed these steps sequentially, with the possibility to iterate back from step 5 to step 3 to improve the artifact.
We further elaborate on these steps in the following paragraphs.
-->

## Problem Identification and Motivation

<!-- The research identifies a gap in current literature search methodologies: many academic databases do not offer fully featured APIs with full nested Boolean operator support [@gusenbauer_which_2020].
This limitation restricts the ability to conduct fully automated academic literature reviews that are highly complex [@li_academic_2022].
The aim of this paper is to design and develop the BEALS technique to emulate nested Boolean operators for APIs that do not support them natively.
This technique can be applied to different APIs of digital libraries, including APIs that only support single keyword searches, as well as those that already support basic Boolean query searches but still have certain limitations in functionality.
This technique will be implemented as an extension to the open-source *search-query* package and will be implemented and demonstrated for the digital library *Crossref*.
The DSR methodology is chosen due to its focus on creating and evaluating artifacts that solve problems in research and practice.
Therefore, this approach is well suited to address the limitations of API-based academic literature searches and the development of an artifact to overcome these issues.-->
As outlined in the introduction, there is a significant gap between what researchers need from academic search systems and what is already available [@li_academic_2022].
APIs lack many features that would be needed for fully featured APIs.
Due to these limitations in the APIs, the execution of database searches cannot be fully automated yet.
Solving this problem focuses on extending the functionality of API-based searches in search systems such as *Crossref* that lack native Boolean query support.
This new approach allows researchers to compensate for shortcomings of existing search systems by emulating the required capabilities independently.

## Objectives of the Solution

<!-- Our objective is to enhance the process of academic literature searches by designing and implementing the QuEALS technique.
The ultimate goal is to make literature searches more efficient, allowing researchers to automate tasks that currently rely on manual actions like retrieving literature through the web interface.
A key focus of this work is to develop a prototype that implements the QuEALS technique and emulates Boolean operators such as *AND* and *OR* for the *Crossref* API.
This is particularly important because *Crossref* does not natively support Boolean operators, which currently limits its functionality for conducting complex searches with its web interface or API.
Thereby, we aim to enhance API-based query execution by enabling APIs with limited native functionality to support academic literature search queries. -->

Our objective is to enhance the process of academic literature searches by designing and implementing the QuEALS technique.
The ultimate goal is to make literature searches more efficient, allowing researchers to automate tasks that currently rely on manual actions like retrieving literature through a web interface.
A key focus of this work is to develop a prototype that implements the QuEALS technique and thereby demonstrates how local query emulation can extend the functionality of existing APIs.
By extending APIs with enhanced search capabilities and enabling more complex search queries, the need for manual workarounds through web interfaces and local post-filtering is reduced.

The formulation of search queries involves various search capabilities, including (1) Boolean operators, (2) nested queries, (3) phrase searching, (4) proximity operators, (5) (multi-)field searching and (6) truncation and wildcard-based term expansions [@macdonald_searching_2024; @gusenbauer_which_2020].
Given the importance of Boolean searching in systematic search strategies, the Boolean operators AND and OR were selected as the initial focus of QuEALS.
These Boolean operators enable researchers to combine search concepts through nested queries, thereby supporting the retrieval of relevant records [@gusenbauer_which_2020].
The emulation of AND and OR is particularly important for *Crossref*, as it does not natively support Boolean operators, which limits its functionality for conducting complex searches through its web interface or API.

The QuEALS prototype currently addresses the first three capabilities – Boolean operators, nested queries, and phrase searching – by emulating nested Boolean operators and applying exact term and phrase matching.
Other search capabilities remain outside the current implementation but are considered as potential areas for future work.
By emulating the Boolean operators AND and OR, QuEALS aims to enhance API-based query execution for *Crossref* and demonstrates a technique for extending APIs with limited native functionality to support more complex academic literature search queries.

## Design and Development

The artifact was designed in multiple design-evaluation cycles.
A detailed description of the artifact's design is provided in section 4.
The prototype was implemented in Python and demonstrated on the *Crossref* API.
Before implementing the artifact, different search systems and their shortcomings were scanned to select the search system for which the prototype would be implemented.
The following section explains the selection of *Crossref* for the demonstration and evaluation.

## Demonstration

After considering several search systems, including *DBLP*, *Google Scholar*, *Crossref*, and *Semantic Scholar*, we selected *Crossref* to demonstrate the prototype.
The selection was based on three criteria: support for basic keyword searches, lack of support for nested Boolean queries, and availability of result-count estimates, which enable a more efficient design.
While *DBLP* and *Semantic Scholar* also meet these criteria, they already support individual AND and OR operators;
*Crossref* therefore provides a stronger test case for demonstrating that QuEALS can operate on APIs limited to simple keyword searches.
*Crossref* is also particularly suitable because its metadata is cross-disciplinary [@velez-estevez_new_2023],
it provides access to a large corpus of DOI-registered records,
and requests for Boolean-query support have remained unresolved for many years[^2][^3].

<!--
**TODO : the general limitations should be in the "Academic Literature Review Search Barriers" subsection. Here, we should quickly get to the point: We selected *Crossref* for the demonstration becuase ...**

 @gusenbauer_which_2020 discovered in their research that 11 out of 28 search systems they examined did not support (nested) Boolean operators correctly, including common systems such as AMiner, DBLP, or Google Scholar.
In addition to these search systems that did not correctly support nested Boolean operators, other systems had limitations in the search process, such as restrictions on the length of search strings (e.g.
DLBP (127 characters), Google Scholar (256 characters), JSTOR (200 characters) or the number of Boolean operators supported (e.g.
*ScienceDirect* maximum of eight Boolean operators) [@gusenbauer_which_2020; @li_academic_2022].
Therefore, all of these search systems could profit from applying the BEALS technique to overcome those barriers in the search process. 

After considering various search systems including *DBLP*, *Google Scholar*, *Crossref* and *Semantic Scholar* that do not support (nested) Boolean queries correctly or impose other limitations on the search process, such as restricting search string length or the number of operators [@gusenbauer_which_2020; @li_academic_2022], we selected *Crossref* for the demonstration of the prototype.
The decision was based on three criteria: the API supports basic keyword searches (enables automated record retrieval); the API lacks support for nested Boolean queries (need for an emulator); the API enables retrieval of the total number of search results (not strictly required, but it enables a more efficient design).<!-- The decision was based on three criteria: 1) API supports basic keyword searches (enables automated record retrieval) 2) API lacks support for nested Boolean queries (need for an emulator) 3) Availability of the total number of search results (not strictly required, but it enables efficient design, performance evaluation) 

*Crossref* fulfils all three criteria listed above.<!-- *Crossref* fulfills all the criteria presented above as it lacks support for the Boolean operators AND and NOT in its API and web interface, has an API that supports a single keyword search, and the number of total search results for single keyword searches can be retrieved from the API. 

*DBLP* and *Semantic Scholar* also fulfill all three criteria, but unlike *Crossref*, they offer support for single *AND* and *OR* operators.
We selected *Crossref* to demonstrate that the prototype works with APIs that only support simple keyword searches.
To emphasise that the search system only requires an API supporting a simple keyword search for using QuEALS, we selected *Crossref* for the artifact demonstration.

In addition to the criteria above, there are other reasons we chose *Crossref* for the demonstration.<!-- Beside the criteria above, there are more reasons that qualified *Crossref* as suitable search system for demonstrating the QuEALS technique.

Firstly, the metadata retrieval is not restricted to a particular discipline, compared to other search systems [@velez-estevez_new_2023].
This means that researchers from various disciplines can benefit from the solution.
Secondly, *Crossref* is a well-known and frequently used search system containing over 100 million DOI-registered records.<!-- @crossref_metadata; @lammey_using_2016
The assignment of DOIs from *Crossref* to any published records (e.g.
journals, conferences, books) is particularly important as we use the DOIs for identifying records in the evaluation as well as in the implementation of the prototype.
Additionally, as we use a journal-evaluation approach for the prototype, the availability of indexed journals in *Crossref* was particularly important for validating the accuracy of emulated nested Boolean queries as well as the completeness of the returned records.

Lastly, researchers have requested support for Boolean queries in the *Crossref* Community forum for many years[^2][^3], but without success.

[@CrossrefCommunityBoolean2019; @CrossrefCommunityBoolean2024; @CrossrefComunity] However, *Crossref* has not yet implemented support for Boolean operators. Therefore, as the Boolean operator support was previously requested and as Crossref is widely recognised and its API is frequently used [@lammey_using_2016], emulating Boolean operators with the QuEALS technique for *Crossref* shall maximise the prototype's impact on the research community.
These reasons, together with the initial decision criteria, make *Crossref* a suitable search system for demonstrating the prototype.
-->

## Evaluation

<!--
**TODO: maybe move figure 1 (and the specific evaluation setup) to the "Artifact evaluation" section. Here, we could briefly list and justify the evaluation dimensions (with reference to Prat)**
-->

<!-- To evaluate the prototype, we prepared three queries (see Digital Appendix for details). -->
The evaluation of the prototype focuses on assessing its correctness, retrieval completeness and performance.
We selected four queries to test the prototype (see @tbl-test_queries) and measure the occurrence of errors, as well as runtime.<!--
Two potential types of errors, false positives and false negatives [@larsen_understanding_2019, p. 890], were identified as relevant for the evaluation.
visualized in @fig-errors
![Types of errors](figures/error_possibilities.png){#fig-errors width=40%}
-->
The first error type (false positives) refers to records that are returned by QuEALS but do not match the search query.<!-- Therefore, the prototype would return more results than expected, so false positives would be included in the returned dataset. -->
These errors are considered when evaluating correctness (see Correctness Evaluation).
We define correctness as the absence of false positives in the result set, which, in information retrieval terminology, corresponds to a precision rate of 100%.
To ensure that the prototype worked correctly, we used a custom query selection method to verify that all returned records match the input query.<!-- To ensure that the Boolean operator emulation works correctly and only records are returned that match the input search query, we used a custom query selection method implemented in Python. The method offers the functionality to verify that selected records correspond accurately to the input search query. It was used to check if all records that were returned by QuEALS in *Crossref* match the input query. The results of the search are saved in repository -->

The second error type (false negatives) refers to records in *Crossref* that match the query, but that are not retrieved by QuEALS.<!--
 This results in relevant records being missed by the prototype, even though they are indexed in *Crossref*.
In line with the definition of @larsen_understanding_2019 those are referred to as false negatives in the following sections.
 With consideration to these use cases, the artifact was further improved until none of the returned results violated the completeness or correctness evaluation tests.
To test the artifact for correctness and completeness, we developed two approaches that are described in the next sections. -->
We define retrieval completeness as the absence of false negatives in the result set, which, in information retrieval terminology, corresponds to a recall rate of 100%.
To evaluate retrieval completeness, a comparison was performed between the results obtained with QuEALS and those from a journal search (see Retrieval Completeness Evaluation).<!--
 *The Journal of Strategic Information Systems (JSIS)* was selected for the journal search because it is a well-known journal in the field of information systems, and meets the technical requirements for the comparison: It is indexed in *Crossref*, and *ScienceDirect* (the publisher's distribution platform) supports title searches and Boolean operators in its [web interface](https://www.sciencedirect.com/journal/the-journal-of-strategic-information-systems). -->
We assessed retrieval completeness by comparing result sets from the manual journal search with result sets from QuEALS to ensure that no relevant records are missing.

<!-- A journal-centric approach was developed to evaluate completeness.
This approach involves the comparison of the results obtained from the BEALS prototype with those obtained from the journal search.
The selection of the journal for the evaluation process included journals for the comparison, which are indexed in *Crossref* and furthermore recognised as being among the most prominent in the field of information systems [@AIS_journals].
Finally, *The Journal of Strategic Information Systems (JSIS)* was chosen for the evaluation of the BEALS prototype, because *ScienceDirect* (the publisher's distribution platform) supports title searches with nested Boolean operators for searching the *JSIS* journal, and because JSIS is also indexed in *Crossref*.
The evaluation involves comparing results -->
<!-- Therefore, *JSIS* serves as a reference for evaluating the completeness of the BEALS search results.
By using a single journal, the results of the BEALS prototype can be compared to the results of the journal's native search.
Therefore, records in this journal that match the input query, but that were not found by the prototype (false negatives) can be identified.
We illustrate the procedures of the completeness evaluation in @fig-evaluation_steps.

![Steps of the completeness evaluation](figures/evaluation_steps.png){#fig-evaluation_steps width=100%}

Firstly, we checked which articles the journal search identifies by manually entering the search query in the [Web Interface of *ScienceDirect*](https://www.sciencedirect.com/journal/the-journal-of-strategic-information-systems).
The advanced search was used, limiting the results to the *JSIS* and using a title search.
Secondly, the results were extracted and further filtered such that all records exactly matched the input query.
For instance, if the search term is "technology" only articles with this term are considered, and other variations like "technologies" are filtered out.
Afterwards, we retrieved the results with the BEALS prototype by limiting the scope to just the *JSIS*.
During the evaluation phase, we assessed the completeness of the prototype's results by comparing it to the *JSIS* search results and the objectives. -->

Finally, we evaluated the runtime performance of the prototype in real-world settings.
For each of the four queries, we measured the time from starting the prototype until the prototype terminated and returned the results.
We identify API constraints on record retrieval, such as rate limits, as the primary performance bottleneck and examine the relationship between retrieval volume and runtime.
We discuss search filters as a practical strategy for improving prototype feasibility and performance.
To assess their potential time savings, we estimate the yields of queries with journal and/or time filters and compare them with those of unfiltered searches, demonstrating that such filters can substantially reduce the number of records retrieved and, consequently, runtime.
These filtered queries reflect common scenarios in academic research, where the search scope is restricted to specific publication periods or journals.
<!--  For example, @gusenbauer_how_2025 outline a database search approach that involves searching in databases and applying filters to enhance the search precision.
The performance evaluation also assessed how much time can be saved by applying the QuEALS technique in incremental search updates. -->

## Communication

The prototype solution, its design process and the problem that motivated it are described in detail in this paper.
Beyond presenting the solution as a design science research project, we communicated the solution to the public in the following ways:
Firstly, the prototype code is integrated in a Python library and made openly available [@EckhardtEtAl2026].
Secondly, we responded to various posts on the *Crossref* forum which requested support for Boolean queries and referred them to our solution.

# Artifact Design

This section presents the design of the QuEALS artifact.
The QuEALS artifact and prototype were developed in multiple design-evaluation cycles to fulfill all defined objectives and to achieve a high-quality design outcome.
<!-- The design and implementation phases were guided by different meta-requirements and design principles described in the next subsections.

## Design of BEALS

In the first step of designing the artifact, meta-requirements and design principles were defined that guided the implementation phase.

## Meta-requirements

To develop the BEALS prototype that emulates Boolean queries for *Crossref*, meta-requirements were defined.
These meta-requirements were chosen based on the criteria from @prat_taxonomy_2015 and the meta-requirements that @sturm_design_2019 used for their artifact LitSonar, as these requirements reflect important characteristics of systematic literature reviews.

- **MR1 Completeness:** This artifact should identify all records that match the input nested Boolean query to ensure that it fulfils the criteria of comprehensiveness for systematic literature reviews [@hiebl_sample_2023; @sturm_design_2019].
Furthermore, completeness is essential for ensuring reproducibility and maintaining a high rigour in systematic reviews.

- **MR2 Correctness:** The artifact should only return results that match the search query.
Correctness is an essential requirement to ensure that the artifact only delivers relevant and precise results, with no false positives included.

- **MR3 Nested Boolean Query Support:** The artifact should support fully nested Boolean queries once the API supports simple keyword searches.

- **MR4 Reproducibility:** For a given Boolean search, the artifact must yield identical results when executed on the same reference dataset in the database for repeated query execution to ensure reproducibility.
Therefore, it must guarantee consistent results under equivalent conditions.
Ensuring reproducibility is crucial for systematic literature reviews, as it is critical to their reliability [@GusenbauerHaddaway2021].

- **MR5 Performance:** The artifact should work effectively with regard to the existing limitations of APIs.
According to the definition of @prat_taxonomy_2015, effectiveness is "[t]he degree to which the artifact achieves its goal in a real situation" [@prat_taxonomy_2015, p. 265].
Therefore, this requirement should ensure that the prototype can be run within acceptable time and resource constraints for real-world search queries, and that it scales for large datasets.

- **MR6 Feasibility:** The artifact must be feasible within real-world constraints.
This should include technical (building the artifact, without requiring database providers to collaborate), operational (stakeholder integrating and operating the artifact on a daily basis), and economic (impacts of the artifact outweigh development costs) feasibility [@prat_taxonomy_2015].

- **MR7 Adaptability:** The artifact should be highly flexible to ensure adaptability to researchers' needs.
More specifically, the artifact should be adaptable to different APIs and readily integrable with other tools and environments.
This addresses the current limitations of many existing literature review tools, such as LitSonar from @sturm_design_2019, which only support a fixed set of platforms and lack easy integration with other tools.

The meta-requirements were categorized into functional requirements (completeness, correctness, nested Boolean query support), defining the core functionality of the prototype and non-functional requirements (reproducibility, performance, feasibility, adaptability) for ensuring the prototypes reliability and usability.

## Design Principles

Based on the meta-requirements, the design principles were derived that provide clear guidelines for implementing the artifact.
These principles focus on ensuring that the artifact meets the practical needs of researchers.
The design principles are listed below:

- **DP1 Recursive Query Processing:** Queries are processed step-by-step using recursion, guaranteeing completeness by breaking complex queries into smaller, more manageable subqueries.
- **DP2 Modular Design:** To ensure adaptability, the artifact will follow a modular design, allowing researchers to integrate it with different search systems, and easily adapt it to different environments and use cases.
- **DP3 Client-centred functionality:** Whereas many existing literature review tools are web/server-based and not capable of improving their functionality based on user needs, this tool is client-centred and highly flexible.
- **DP4 Custom Query Configurations:** The artifact allows researchers to define their own search query and adapt all keywords and operators to their search.

The connection of the meta-requirements and the derived design principles is shown in @fig-connect_DP_MR.

![Connection Meta-requirements and Design principles](figures/connect_DP_MR.png){#fig-connect_DP_MR width=80%}
-->

## Design

This section describes the design and functionality of the artifact.
The core concept of the QuEALS artifact and the main algorithm are illustrated in @fig-architecture.
The goal of the QuEALS artifact is to add crucial missing functionality—particularly support for Boolean operators—to the search process without relying on the database provider.
This is achieved by independent emulation of missing features, either locally or as part of third-party services.
As a result, the artifact acts as an intermediary component between the search system and the user.

In a conventional search, the user manually executes a query via the database provider's web interface.
QuEALS automates the execution of queries by retrieving records via an API and filtering them to return exactly the set of results that matches the input query.
The artifact requires only access to a simple keyword search via the API to retrieve records; the actual query processing and filtering functionality are decoupled from the database provider's search system.

![Architecture of QuEALS](figures/QuEALS_architecture.png){#fig-architecture width=75%}

<!--
The artifact consists of a recursive query processing component that applies the algorithm to query inputs and a request handler for retrieving records from the API.
During the processing of a query, retrieval calls for single keyword searches are forwarded to the request handler, and the returned result sets are filtered locally to emulate Boolean retrieval.
After one or more iterations of record retrieval and local filtering, the artifact returns the final records for the entered query.

An important design characteristic of the artifact is that its logic is decoupled from the API, meaning that no changes at the API level are required for the artifact to function correctly.
This stems from the objective of developing a solution that does not require collaboration with platform providers.
Keeping the design modular also gives users more flexibility when integrating the solution into existing systems and workflows.
-->

<!-- ![Tree structure Use Case 1](figures/tree_case1.png){#fig-tree_case1 width=80%} -

The Use Case 1 was implemented as a Python query object (listing @lst:query_object_case1):
``` {.python caption="Query object Use Case 1" #lst:query_object_case1}
        search_term1 = OrQuery(["strategy", "strategic"], search_field="ti")
        search_term2 = OrQuery(["technology", "digital"], search_field="ti")
        search_term = AndQuery([search_term1, search_term2], search_field="ti")
```
-->
<!-- AND is root, others are their children -->
<!-- The query can be visualised as a tree structure, which is represented in @fig-query_1_num_res_path. -->
<!--
The run_beals() method is a recursive method used to start and execute the BEALS technique.
To further illustrate how this method operates, the pseudocode of its implementation is depicted below (@fig-algorithm). -->
<!-- (Algorithm @alg:beals). -->
<!--
![The BEALS Algorithm](figures/algorithm.png){#fig-algorithm width=300px}

\begin{algorithm}
\caption{run\_beals() method}\label{alg:beals}
\KwMethod{run\_beals()}\\
\KwData{Operator, Value, Children (optional)}
\KwResult{List of Records}

\If{$\text{operator}$ is False}{
    $\text{records} \gets \text{retrieve()}$\;
}
\Else{
    \If{$\text{value} = \text{``AND``}$}{
        $\text{next\_child} \gets \text{select\_child\_with\_lowest\_yield()}$\;
        $\text{records} \gets \text{next\_child.run\_beals()}$\;
        \For{each $child$ in $\text{children}$}{
            \If{$child \neq \text{next\_child}$}{
                $\text{records} \gets child.\text{filter\_records}(\text{records})$\;
            }
        }
    }
    \ElseIf{$\text{value} = \text{``OR``}$}{
        \For{each child in $\text{children}$}{
            $\text{child.run\_beals()}$\;
        }
        \For{each $child$ in $\text{children}$}{
            $\text{records.extend}(\text{child.records})$\;
        }
    }
    \Else{
        \textbf{raise} \text{ValueError(``Operator is not yet supported.``)}\;
    }
}
\text{remove\_duplicates}()\;
\KwRet{$\text{records}$}
\end{algorithm}
To start the prototype, an instance of the *BEALSCrossref* class with the query object as an input parameter is generated. Afterwards, the `run_beals()` method is called to start the BEALS prototype with the query as input.
-->

The QuEALS algorithm details how the artifact processes a search query.
The input query is represented as a tree data structure, where operators correspond to the nodes and search terms to the leaves.
The algorithm processes this query tree recursively until all search terms have been evaluated.
When processing a node, the algorithm distinguishes between search terms, *OR* operators, and *AND* operators.
Firstly, when encountering a search term, the records for that term are retrieved from the API with a single keyword search.<!-- The results are then further filtered locally for the exact search phrase. This is done because when given a search phrase with multiple terms, the *Crossref* API also returns results that match only one term from the phrase instead of the whole phrase. -->
Secondly, when encountering an *OR* query, the method is applied recursively to all children of the query and the retrieved result sets are joined.
Thirdly, when encountering an *AND* query, only the records for the child with the lowest estimated yield are retrieved to improve efficiency.
This technique preserves the correctness of the result set while requiring fewer API calls, since in a Boolean *AND* query, the result set of the whole query has at most the elements of the result set of the child with the lowest yield.
The other children of the *AND* query are then applied to the result set one by one until only those records remain that match the entire *AND* query.

<!--The result set of the AND query is then further filtered: records that do not match the original query are filtered out.
This is achieved by applying all children of the AND query to the result set one after the other and only keeping the matches, which has the same effect as applying the entire AND query on the result set.
If a child of the AND query is not a search term but another compound query, the filter method works recursively until all search terms are evaluated.-->

To estimate yields, the yields of individual search terms are first collected and then used to calculate estimates for compound queries.
At this stage, the calculation only has access to the yields of the search terms, but not any information about the records in the result sets.
Therefore, it does not account for duplicate records when combining the yields of search terms, nor whether the exact term is included in the title of the results.
As a result, the calculation is only an estimate.<!-- As the method does not check whether duplicate records are included in the number of matches, nor whether the exact term is included in the title of the results, the result of the calculation is only an estimate. The total yield is estimated for each child and only the child with the lowest estimated yield is evaluated next. This is done to ensure efficiency, as it results in a faster runtime and fewer API calls. -->
The formula to estimate the yield of a query is depicted below:

$$
\text{estimate\_yield}(\text{query}) =
\begin{cases}
    \min \left( \text{estimate\_yield}(c) \;\middle|\; c \in \text{query.children} \right), \text{if } \text{query is AND}, \\[4pt]
    \text{sum} \left( \text{estimate\_yield}(c) \;\middle|\; c \in \text{query.children} \right), \text{if } \text{query is OR}, \\[4pt]
    \text{get\_len\_total()}, \text{otherwise}.
\end{cases}
$$

Yield estimation is an additional step that increases the efficiency of the QuEALS technique; however, it is not critical for its effectiveness.
As long as the API of the database provider supports a single keyword search, the technique can still be applied.

@fig-QuEALS_process visualizes the process described above on a simple *AND* query.
Since the algorithm is defined recursively, it can process arbitrarily complex nested queries.

![QuEALS process example](figures/BEALS_process.png){#fig-QuEALS_process width=100%}

<!-- In the case of operator, the method recursively calls itself on the child queries.
In the absence of an operator, the total length of records is retrieved from the API for the given search term.
For the previous example search query the number of estimated records for each child is visualised in @fig-query_1_num_res_path.

As a first step, the yields of the children of the query are estimated using the yield estimation formula.
In this example, the left child "strategy" OR "strategic" has a lower estimated yield (570,058 < 1,352,804), so it is selected for retrieval.
After the result for the selected query have been retrieved, they are further processed: the results sets for the OR query's children are joined, duplicate records are removed, and the results are filtered based on the original AND query.
In this example, records in the result set that do not match the original AND query `("strategy" OR "strategic") AND ("technology" OR "digital")` are filtered out.
The process results in the final set of records that match the AND query.

When filtering the records, their titles are searched for the exact terms of the (non-operator) nodes to ensure consistency, as *Crossref* also only searches for exact terms and does not offer the possibility of using wildcards.

In our example, over 500 thousand records were retrieved in total for the substring "(strategy OR strategic)".
Thereby, duplicate records were removed, and they were further filtered for the exact terms based on the records' titles.
To obtain the final results, these records were then further filtered for the second substring "(technology OR digital)".

The number of results represents the number of records that the *Crossref* API returned for the specific keyword search.
API call in Anhang?? e.g.
https://api.crossref.org/works?query.title=%22services%22
For the OR operator, the numbers of its children were summed according to the formula above.
After estimating the smallest yield for all children of the current node, the select_child_with_lowest_yield() method returns the child with the smallest yield, and the run_beals() method is started again for this child due to the recursive design.
-->

## Development

We developed the prototype for the *Crossref* search system based on the design framework described in the previous section.
The prototype was developed as part of an open-source Python package for enhancing search queries [@EckhardtEtAl2026].
The complete code and documentation for the prototype are available in the Git repository.

The prototype was implemented to be client-centered and modular, as it is intended to run independently and be easily placed as an intermediary component between search system and user.
Queries are implemented as a tree data structure and can be defined programmatically by the user.
To implement the QuEALS algorithm, we implemented several methods for filtering records, removing duplicates and estimating yields, along with unit tests to verify correct behavior.
For yield estimation we used the *Crossref* API feature to retrieve the total number of matches for a keyword search.
The *search-query* library [@EckhardtEtAl2026] was used to retrieve records from the *Crossref* API via single keyword searches.

<!-- Whereas many tools for literature searches are client/server based, the prototype was implemented client-centred and with a modular design, which corresponds to the architecture in @fig-architecture.
The main functionality is located in the *QuEALSCrossref* class, which accepts the query object as an input parameter when generated.
Query objects can be defined programmatically and are processed by `run_queals()` method, which implements the main algorithm of the QuEALS technique.
In addition, helper methods for filtering the records (`filter_records()`) and removing duplicates (`remove_duplicates()`) were implemented.
Python dictionaries were used with the records' DOI as keys for sorting out duplicates, as well as comparing titles.
The `select_child_with_lowest_yield()` method implements the calculation of yield estimates.
To collect the yields of the search terms that serve as the starting point for the estimates, we used *Crossref*'s feature to retrieve the total number of matches for a keyword search via its API.
Furthermore, unit tests were added to ensure the correct behaviour of the implemented methods.

An existing library was used to implement the retrieval the records from the *Crossref* API (**Anonymous reference**).
During the processing of a query, multiple HTTP requests with single keywords are sent to the *Crossref* API for retrieving the records.
If the keyword search consisted of a search phrase with multiple terms, the retrieved records had to be filtered locally by the prototype for the exact search phrase, as the *Crossref* API also returns results that match only one term from the phrase instead of the entire phrase.
-->

# Artifact Evaluation

In the following, we evaluate the retrieval completeness, correctness, and performance of the QuEALS prototype.
We selected four realistic example queries, as reported in @tbl-test_queries: queries that follow the common Building-Blocks structure and queries with slight deviations from it.
The results of the evaluation and the search strings are summarized in @tbl-evaluation_results (further details are available in the digital appendix).
For each query, the final records are saved in a separate folder of the QuEALS evaluation repository.

| **Query ID** | **Query String**                                                                                                          |
|-------------:|:--------------------------------------------------------------------------------------------------------------------------|
| 1            | (strategy OR strategic) AND (technology OR digital)                                                                       |
| 2            | (("knowledge work" OR "digital labor" OR "services") AND ("platform" OR "market" OR "outsourcing")) OR "microsourcing"    |
| 2.1          | (("knowledge work" OR "digital labor" OR "services" OR "service") AND ("platform" OR "platforms" OR "market" OR "markets" OR "outsourcing")) OR "microsourcing" |
| 3            | (“Artificial Intelligence” OR “substitution” OR “augmentation” OR “assemblage”) AND (“ethics” OR “transparency” OR “accountability” OR “privacy” OR “maleficence” OR “justice” OR “fairness” OR “beneficence” OR “sustainability” OR “responsibility” OR “autonomy”) AND (“management” OR “strategy” OR “corporate strategy” OR “business strategy” OR “functional strategy” OR “planning processes” OR “strategic processes” OR “tactical processes” OR “operational processes”)                 |
| 4            | (("knowledge work" OR "digital labor" OR "services") AND (("platform" AND "market") OR "outsourcing")) OR "microsourcing" |
: Test queries for the evaluation {#tbl-test_queries}

*All of the queries use "Title" as the search field.*

<!-- | 1.1          | $Query 1 AND from-pub-date:2015-01-01                                                                                     |
| 1.2          | $Query 1 AND (journal="MIS Quarterly" OR journal="Information Systems Research" OR ...)                                      
The following use cases were developed:

1) **Use Case 1:** (strategy OR strategic) AND (technology OR digital)
2) **Use Case 2:** (("knowledge work" OR "digital labor" OR "services") AND ("platform" OR "market" OR "outsourcing")) OR "microsourcing"
3) **Use Case 3** [@heyder_ethical_2023, p. 35]**:** (“Artificial Intelligence” OR “substitution” OR “augmentation” OR “assemblage”) AND
                   (“ethics” OR “transparency” OR “accountability” OR “privacy” OR “maleficence” OR “justice” OR “fairness” OR “beneficence” OR “sustainability” OR “responsibility” OR “autonomy”) AND
                   (“management” OR “strategy” OR “corporate strategy” OR “business strategy” OR “functional strategy” OR “planning processes” OR “strategic processes” OR “tactical processes” OR “operational processes”)
4) **Use Case 4:** (("knowledge work" OR "digital labor" OR "services") AND (("platform" AND "market") OR "outsourcing")) OR "microsourcing"

 (“Automation” OR “Automating” OR “Automated” OR “Automatic” OR “Automates” OR “Mining”) AND (“Systematic review” OR “Systematic Literature Review”) [@van_dinter_automation_2021] -->
Query 1 exemplifies the Building-Blocks approach, as different concepts (strategy, technology) are linked with the *AND* operator and different synonyms (strategy, strategic) are connected by the *OR* operator.
Query 2 is based on @wagner_exploring_2021 to test a slightly different structure, and assess if the prototype works for more complex structured queries.
Whereas many search systems have constraints regarding Boolean operators and search strings [@gusenbauer_which_2020], the QuEALS prototype should also work for long search queries and multiple nested Boolean operators.<!-- (e.g. *ScienceDirect* limits the number of Boolean operators to eight for each search field [@li_academic_2022]) -->
Query 3, which was taken from @heyder_ethical_2023, reflects a more complex scenario by using 23 Boolean operators in one query.
The last query depicts a slight variation of Query 2, which was developed to evaluate the correct behavior of multiple nested Boolean operators and shows the effects on performance and the number of final results.
Across the test queries, we evaluated correctness, retrieval completeness, and performance, as described in the methods section.

<!-- should I round the numbers? 569k and 354k -->
<!-- | **Total records retrieved** |  569,208  | 353,855  | 759   | -->
<!-- The field "Records retrieved" in table @tbl-performance_eval indicates how many records were retrieved from the *Crossref* API in total. -->
<!-- |  | **Use Case 1.0** |  **Use Case 1.1** |  **Use Case 1.2**|
|:-----------------|:-----------:|:----------:|:---------:|
| **Number of results** |  11,909   | 8,389 | 116 |
| **Time elapsed** | 40 min    | 26 min  | 20 sec |
| **Filter** | None    | Time range  | Journal |
: Performance evaluation {#tbl-performance_eval} -->

| **Query**                         | 1      |  2      | 2.1 | 3      | 4      |
|:----------------------------------|------:|------:|------:|------:|---:|
| **Correctness**                   |
| Query results                 | 11,909 | 7,159  | -   | 84     | 896    |
| False positives                   |      0 |  0      | -   | 0      | 0      |
| **Retrieval completeness**        |
| Query results^†^              | 26     |  9      | 9   | -      | 4      |
| Remaining records after filtering | 23     |  5      | 9   | -      | 4      |
| False negatives                 | 0      |  0      | 0   | -      | 0      |
| **Performance**                   |
| Query results                 | 11,909 |  7,159  | -   | 84     | 896    |
| Processing time (min:sec)          | 40:00  | 36:00  | -   | 52:00  | 15:00  |
: Evaluation results {#tbl-evaluation_results}

*Notes. Queries: see @tbl-test_queries.*
*^†^Search space restricted to papers published in JSIS.*
*“-” indicates that the evaluation was not applicable for that query.*

## Correctness Evaluation

To evaluate correctness, the search queries defined above were executed by the prototype.
For each set of results, a local selection method (see appendix) was used to verify that all records retrieved matched the original query.
No false positives were detected in queries 1--4.

<!-- **Use Case 1**
The BEALS prototype returned 11,909 results for the first search string, (strategy OR strategic) AND (technology OR digital).
Processing and filtering took 40 minutes.
The selection method verified that all retrieved records matched the search string, with no false positives detected.

**Use Case 2**
For Use Case 2, (("knowledge work" OR "digital labor" OR "services") AND ("platform" OR "market" OR "outsourcing")) OR "microsourcing", the prototype yielded 7,159 records.
The total processing time was 36 minutes.
Similar to Use Case 1, no mismatches were found, which confirms the prototype's correctness in handling nested Boolean queries.

**Use Case 3**
Use Case 3 presented a complex query with 23 Boolean operators, including terms such as ("Artificial Intelligence" OR "substitution" OR "augmentation" OR "assemblage") and multiple conditional constraints.
The prototype returned 84 records after 52 minutes of processing for this query.
Despite the large number of Boolean operators and the query's complexity, all the yielded records met the search query's criteria, as verified by the query selection method.
This emphasizes the correct handling of numerous Boolean operators by the BEALS prototype, which makes it valuable for researchers to overcome existing API constraints in terms of the number of Boolean operators allowed as well as the maximum search string length.
Furthermore, this use case shows how highly complex queries can be evaluated in a reasonable amount of time.
This underlines the efficient handling of search strings by the BEALS prototype, especially regarding AND operators, by retrieving only the lowest yield and filtering the results in the next step.

**Use Case 4**
For the last use case, Use Case 4, which consists of the search string (("knowledge work" OR "digital labor" OR "services") AND (("platform" AND "market") OR "outsourcing")) OR "microsourcing", the BEALS prototype yielded 896 results in only 15 minutes.
Again, all final results were validated with the query.selects() method such that all of them match the query.
For this search term, no false positives were identified, demonstrating the prototype's efficiency and correctness in handling this complex use case with multiple nested Boolean operators.

|  | **Use Case 1** | **Use Case 2**| **Use Case 3** | **Use Case 4**|
|:--------------------|:----------:|:----------:|:----------:|:----------:|
| **Number of results** |  11,909  | 7,159  | 84 | 896 |
| **Time elapsed** | 40 min    | 36 min | 52 min | 15 min |
| **Results fit to query** <br> (no false positives) | \checkmark   | \checkmark  | \checkmark  | \checkmark  |
: Results correctness evaluation \label{tab-correctness_eval} -->

## Retrieval Completeness Evaluation

To evaluate retrieval completeness, the journal-based evaluation was conducted using *JSIS* as the reference scope.
For each query, two searches were performed, expecting identical results: one using the prototype and the other using the *ScienceDirect* web interface.
The search scope was limited to *JSIS* and the title field for both searches.
To allow for a fair comparison of the result sets, results of the *ScienceDirect* search were corrected based on two criteria:

1. **Records must match the original query**.
  This was necessary to correct for expanded query interpretation by search systems because *ScienceDirect* includes term variations, such as the plural form of search terms, potentially returning results that do not strictly match the original query.
  Consequently, records that do not exactly match the query are excluded.

2. **Record metadata must be identical**.
  This was necessary to correct for the database ground truth, because in some cases, the titles of records indexed in *Crossref* do not match the titles, as indexed in *ScienceDirect* (e.g., a subtitle being included in the *JSIS* title field but not in the *Crossref* title field).
  Records where the title in *Crossref* did not match the title in *ScienceDirect* were excluded.

We evaluated the retrieval completeness of Queries 1, 2, 2.1, and 4.
For each query, the records removed according to the two criteria are in the appendix.
Query 2.1 was included in the retrieval completeness evaluation as a variant of Query 2, with term variations added to mimic the expanded query interpretation by *ScienceDirect*.

- **Query 1**: *ScienceDirect* returned 26 results, and QuEALS returned 23 results.
  From the *ScienceDirect* set, we removed 2 records, which did not match the original query (criterion 1).
  In addition, we removed 1 record from *ScienceDirect*, which resulted from different titles (criterion 2).
  A comparison showed that the remaining records of *ScienceDirect* and QuEALS are identical, confirming retrieval completeness.
- **Query 2**: *ScienceDirect* returned 9 results, and QuEALS returned 5 results.
  From the *ScienceDirect* set, we removed 4 records, which did not match the original query (criterion 1).
  A comparison showed that the remaining records of *ScienceDirect* and QuEALS are identical, confirming retrieval completeness.
- **Query 2.1**: *ScienceDirect* and QuEALS each returned 9 results. A comparison showed that the records in the result sets are identical, confirming retrieval completeness.
- **Query 3**: not evaluated, as it exceeds the 150-character limit of the *ScienceDirect* title search.
- **Query 4**: *ScienceDirect* and QuEALS each returned 4 results. A comparison showed that the records in the result sets are identical, confirming retrieval completeness.

<!-- **Use Case 1:** (strategy OR strategic) AND (technology OR digital)
The journal search initially returned 26 records, which were further filtered.
Two records were filtered out because they included slight variations of the search term and not the exact term ("strategies" instead of "strategy") (see appendix).
One record was filtered out of the JSIS results as it has a shorter title in *Crossref* than in JSIS (see appendix).
The title did not match the search query due to the lack of either the term "technology" or "digital" and was therefore not identified by the prototype.
Therefore, 23 records from 26 remained in the scope of the JSIS search.
At the same time, the results from *Crossref* for the search query were retrieved by the BEALS prototype.
The BEALS *Crossref* prototype identified and returned 23 records for the first search query in the JSIS journal.
Finally, those two sets of records were compared, and the JSIS search results matched the results of the BEALS prototype.

**Use Case 2:** (("knowledge work" OR "digital labor" OR "services" OR "digital labour") AND ("platform" OR "market" OR "outsourcing")) OR "microsourcing"
This use case depicts a nested Boolean query following the Building-Block structure.
In the Journal of Strategic Information Systems, nine records were found for this query.
These were saved and further filtered based on the criteria that were defined before.
Four of those nine articles were filtered out because not all search terms matched exactly (see appendix).
The BEALS prototype yielded five results that were saved and compared to the JSIS search results.
All five records matched.
To further test the BEALS prototype for completeness, we adapted the search query from Use Case 2 slightly to include more variations of the keywords.
The refined search query is depicted below.

**Use Case 2.1:** (("knowledge work" OR "digital labor" OR "services" OR **"service"**) AND ("platform" OR **"platforms"** OR "market" OR **"markets"** OR "outsourcing")) OR "microsourcing"
As presented above, the second use case was refined such that the query includes the plural forms "platforms" and "markets" as well as the singular form "service".
The BEALS prototype was run with this slight adaptation and returned nine results, the same ones as returned by the initial JSIS search.

The third use case (Use Case 3) was excluded from this evaluation as it contains 23 Boolean operators and 465 characters, which exceeds the 150-character limit of the *ScienceDirect* title search.

**Use Case 4:** (("knowledge work" OR "digital labor" OR "services") AND (("platform" AND "market") OR "outsourcing")) OR "microsourcing"
For the fourth use case, the BEALS prototype returned four results, which were also returned by the JSIS search.
All records matched the search query, whereby no records were filtered out of the JSIS scope.

|                | **JSIS Initial results** | **JSIS Filtered out** | **JSIS Final results** | **BEALS Final results** | **Prototype Evaluation** |
|:-----------------|:---------:|:-------------:|:------------:|:-----------:|:--------------:|
| **Use Case 1** | 26 | 3  | 23  | 23  | \checkmark  |
| **Use Case 2** | 9 | 4    | 5  | 5  | \checkmark  |
| **Use Case 2.1** | 9 | -    | 9  | 9  | \checkmark  |
| **Use Case 3** | - | -    | -  | -  | -  |
| **Use Case 4** | 4 | -    | 4  | 4  | \checkmark   |
: Results of the completeness evaluation \label{tab-evaluation_completeness}

For further clarification, articles were excluded from the original JSIS results for falling into one of two categories:
The first category includes records that did not exactly match the search term.
For example, if the plural version of the term was returned (e.g. "platforms" instead of "platform") or other slight variations of the term.
The second category includes records, where the title in *Crossref* did not match the title in JSIS, for instance when the subtitle was included in the JSIS title field but not in the *Crossref* title field.

|                | **A** | **B** | **C**  |
|:------------------|:------------:|:----------:|:-----------:|
| **Use Case 1** | 2 | 1  | -  |
| **Use Case 2** | 4 | - | -  |
| **Use Case 2.1** | - | - | -  |
| **Use Case 4** | - | - | -  |
: JSIS Records filtered out \label{tab-evaluation_completeness_filter}

**A** = not an exact term (e.g.
plural version, etc.)
**B** = different title in *Crossref*
**C** = other -->

## Performance Evaluation

To evaluate performance, we measured the processing time of the prototype in different scenarios, i.e., the time it takes from the start of the QuEALS prototype until the results are returned.
The evaluation table shows the final number of records matching the query after local filtering.
Note that the number of records retrieved from the API before filtering can be substantially larger than the final result set.
For Query 1, it took 40 minutes from the start of the QuEALS prototype to return 11,909 records (5.0 records/second).
Query 2 was processed in 36 minutes, returning 7,159 records (3.3 records/second);
Query 3 returned 84 records after 52 minutes (0.03 records/second);
Query 4 returned 896 records after 15 minutes (1.0 records/second).
<!-- The relatively slow runtime for Query 3 is explained by the large set of *OR* connections, requiring disproportionately more records to be retrieved before filtering.
As the complementary analyses showed, adding time-based or journal-based filters reduced runtime. -->

<!--
TODO:
- Argue that even worst case scenarios are preferable to manual searches
- Discuss further possible performance optimizations as future work
-->

### Scalability and Performance Optimization

With regard to the runtime and scalability of QuEALS, API rate limits and request-response times are the primary bottlenecks, whereas local filtering and deduplication make only a minor contribution to runtime.
Accordingly, scalability is primarily determined by the number of records that must be retrieved from the API.
Since the API rate limit and per-request retrieval limit are fixed, retrieval time scales linearly with the retrieved count.
For a typical building-block AND query, the retrieved count is determined by the child with the lowest estimated yield.
If this child is an OR query, its yield can grow quickly with the number of search terms because each term requires a separate keyword search.
Query 3 exemplifies such a worst-case scenario in which even the child with the lowest estimated yield is an OR query containing a large amount of search terms.
Although Query 3 produces a small result set after local filtering, the disproportionately large count of records the prototype must retrieve results in a relatively long runtime.
In contrast, for Query 1 with the scope restricted to the journals *MIS Quarterly* and *Information Systems Research*, total execution time decreased from 40 minutes to 20 seconds due to the lower retrieval volume resulting from the narrower search scope.


A key question for the scalability of QuEALS is therefore how the number of records retrieved before local filtering can be reduced in realistic search scenarios.
One effective approach is to specify filters directly in the API requests, narrowing the scope of the search before retrieval.
In practice, searches for systematic reviews are often scoped with additional filters.
Journal filters, for example, allow researchers to limit their scope to highly valued results and, therefore, only retrieve relevant results for their search [@webster_analyzing_2002].
Similarly, time-based filters are often used in the context of search updates and living reviews, in which literature samples are periodically updated with newly published records.
In @tbl-yield_estimations, we used the yield estimation feature to estimate the yield of real-world IS search queries under different journal scopes, and compared them to unfiltered (global) search.
The journal scopes were selected from *LitBaskets* [@WangBoellCiriello2026], with each successive basket extending the previous one by including additional journals. 
The 2XS basket corresponds to the *AIS Basket of Eight*.
The results show substantial reductions in the estimated yields and, consequently, the number of records the prototype would need to retrieve across all journal-based searches, even for larger baskets containing up to 51 peer-reviewed IS journals (basket M).
Furthermore, combining journal scopes with a 2025 publication year filter further greatly reduces retrieval volume.

| Publication years | Scope and queries | Q5 | Q6 | Q7 | Q8 | Q9 | Q10 |
|:---|:------------------|---:|---:|---:|---:|---:|----:|
| All years | 2XS | 31 | 128 | 179 | 265 | 1,157 | 1,221 |
| All years | XS | 68 | 312 | 682 | 576 | 3,273 | 5,349 |
| All years | S | 128 | 584 | 1,285 | 1,138 | 6,993 | 8,947 |
| All years | M | 281 | 964 | 2,741 | 1,879 | 9,807 | 14,755 |
| All years | Global | 122,616 | 413,582 | 417,487 | 476,498 | 1,037,590 | 4,732,965 |
| 2025 | 2XS | 0 | 3 | 3 | 5 | 31 | 21 |
| 2025 | XS | 1 | 19 | 47 | 12 | 179 | 186 |
| 2025 | S | 3 | 40 | 77 | 28 | 386 | 306 |
| 2025 | M | 8 | 57 | 171 | 55 | 536 | 495 |
| 2025 | Global | 14,386 | 35,216 | 46,997 | 25,120 | 96,163 | 331,487 |
: Estimated yield by journal filtering strategy {#tbl-yield_estimations}

*Notes. Full queries are available in the digital appendix.*

<!--
Q5: `Krogh2012`
Q6: `ZazaJosephArmstrong2022a`
Q7: `ZazaJosephArmstrong2022b`
Q8: `OesterreichAntonTeuteberg2022`
Q9: `HeKing2008`
Q10: `RobertsJeyarajPullinEtAl2023`
-->

<!-- More comprehensive version of the above table
| --- | --- | --- | --- | --- | --- | --- |
| 2xs | 31 | 128 | 179 | 265 | 1,157 | 1,221 |
| xs | 68 | 312 | 682 | 576 | 3,270 | 5,348 |
| s | 128 | 584 | 1,285 | 1,138 | 6,990 | 8,945 |
| m | 281 | 964 | 2,741 | 1,879 | 9,804 | 14,753 |
| 2xs_time | 0 | 3 | 3 | 5 | 31 | 21 |
| xs_time | 1 | 19 | 47 | 12 | 179 | 186 |
| s_time | 3 | 40 | 77 | 28 | 386 | 306 |
| m_time | 8 | 57 | 171 | 55 | 536 | 495 |
| global | 122,616 | 413,582 | 417,487 | 476,498 | 1,037,590 | 4,732,965 |
-->

<!--
We evaluated performance with filters by applying time-based and journal filters to Query 1 through an extension of the `build_url()` method (see appendix).
Query 1.1 applies a time-based filter of 10 years, reducing the runtime from 40 to 26 minutes. 
Query 1.2 applies a journal filter to the *Senior Scholars List of Premier Journals* [@AIS_journals], resulting in a substantial reduction in runtime from 40 minutes to 20 seconds.
These reductions in runtime can be attributed to the narrower search scope and the resulting decrease in the number of records that have to be retrieved from the API.
-->

The analysis indicates that runtimes for realistically scoped searches, particularly those with journal filters, are more feasible than those observed for broad, global searches. 
In practice, particularly when runtime is a critical consideration, the prototype is better suited to more narrowly scoped searches that utilize filters.
In the context of systematic reviews, a constrained search scope with filters might also represent a more realistic search scope compared to an unrestricted *Crossref* search, since systematic searches typically are designed to achieve a suitable balance of precision and recall.

<!-- After ensuring correctness and completeness, we evaluated how efficiently the BEALS prototype performs.
Therefore, to ensure that the prototype works efficiently and performs well not only on small but also on large datasets, the prototype was tested in different scenarios.
Use Case 1 is structured according to the popular building block structure described by @booth_unpacking_2008 and @GusenbauerHaddaway2021 to ensure that it represents a real-world scenario.
Researchers often apply filters to their database search, such as time range filters in order to achieve the highest possible search accuracy<!-- Quelle hinzufügen - Watson?? -->

<!--
**Performance with time-based filters**

Query 1.1 applies an additional time-based filter of 10 years to Query 1, which was implemented in the `build_url()` method (see appendix).
For example, researchers might only be interested in digital strategies from the last 10 years, and limit their scope to this time period (e.g., @li_mengchen_information_2022 limit their scope to articles published from 2010).
Therefore, we represented this scenario by adding a filter (from-pub-date:2015-01-01) to the URL to only retrieve records published from 2015 until now as described in the *Crossref* API documentation[^1]. [@CrossrefAPI_docs].
For this query, the prototype returned 8,389 records after 26 minutes (5.4 records/second). 

**Performance with journal-based filters**

To test another common scenario, Query 1.2 adds a journal-based filter to the original Query 1.
This was accomplished by extending the `build_url()` method (see appendix).
Filtering for specific journals allows researchers to limit their scope to highly valued results and, therefore, only retrieve relevant results for their search [@webster_analyzing_2002].
Researchers might choose to limit their scope to journals and conferences that have a good rating, for example, in the *Senior Scholars List of Premier Journals* or the *ABDC Journal Quality List*.
[@AIS_journals], [@ABDC_ranking]
For example, @li_mengchen_information_2022 restricted their search to papers that are published in a journal included in the *Australian Business Deans Council* (ABDC) list or the *Academic Journal Guide* (AJG), with a ranking of 2 or higher.
Therefore, we want to evaluate the prototype based on a similar use case and limit the results to a selection of journals.
Specifically, we chose the eleven top journals in the field of Information Systems, i.e., the *Senior Scholars List of Premier Journals*, to demonstrate how the prototype performs for a journal collection. [@AIS_journals]
For this query, the prototype returned 116 records after 20 seconds (5.8 records/second).

VHB Journal ranking [@VHB_ranking]

# Maybe for the discussion

Therefore, Queries 1.1 and 1.2 depict small variations of Query 1 by including filters that limit the scope of the results.
In doing so, we want to measure how these variations impact the performance of the prototype.
Researchers often apply filters to their database search to improve precision or save time when updating the search.
We want to include these scenarios in our evaluation to emphasize the relevance of our prototype for researchers.


These eleven journals are listed below:

- Decision Support Systems
- European Journal of Information Systems
- Information & Management
- Information and Organization
- Information Systems Journal
- Information Systems Research
- Journal of the AIS
- Journal of Information Technology
- Journal of MIS
- Journal of Strategic Information Systems
- MIS Quarterly

To limit the scope of the search, only the build_url() method was adapted slightly to add the journal filter.
The prototype returned 116 results for Use Case 1.2, which is a significantly lower number than in the previous use cases.
Also, the time it took from the start until the final results were retrieved was only 20 seconds.
The results of all three use cases are presented in @tbl-evaluation_results.
The number of results presents the final number of records returned from the prototype.
The elapsing time was measured from the start of the prototype until the results were returned from the prototype. -->

# Discussion

## Principal Findings

<!-- The implementation phase of the BEALS prototype included multiple difficulties like working with the *Crossref* API's limitations and correctly retrieving and filtering large datasets.
This was ensured by multiple recursive methods that guarantee a complete traversal of the search query, as well as multiple unit tests during the implementation phase.
The evaluation tested the prototype's correctness, completeness, and performance in handling a variety of search queries.

Firstly, correctness was evaluated by executing four test queries on the prototype.
The evaluation demonstrated that the prototype works correctly, as no false positives were detected in the result sets.
 Through the testing with complex nested Boolean queries and very long queries, the prototype was tested in really complex settings, yet ensuring correct results within a feasible amount of time.
All use cases were evaluated in under one hour, whereby Use Case 3 took the longest to complete, with 52 minutes.

Secondly, completeness was evaluated by comparing the result sets of the journal search to those of the prototype.
The evaluation demonstrated that the prototype retrieves complete results, as all relevant records were included and no false negatives occurred.
While evaluating the completeness of the search results, most often, records were filtered out of the JSIS search results because not all of the terms exactly matched the terms in the record's title.
To further analyse the behaviour of the prototype, these variations were added to Query 2.1 to ensure that the strict filtering was the cause of the fewer results from the prototype.
After adding more term variations to the query, all the records that had been filtered out for Query 2 were identified by the BEALS prototype.
This shows that the prototype is working correctly, and the results are complete, whereby all variations of terms that should be included in the results have to be appended to the search string.
Therefore, Use Case 2.1 demonstrated the possibility of expanding the search by including more variations of the search terms. -->

Overall, the evaluation provides evidence of feasibility and promising performance in the examined scenarios.
No false positives were observed in the correctness evaluation, and no false negatives were observed in the evaluated retrieval-completeness cases.
The performance evaluation showed that even for complex, nested queries the prototype returned the results within an acceptable runtime, with all tests completing in under an hour.
Furthermore, applying search filters with the prototype can both narrow the search scope and significantly reduce retrieval volume and consequently, runtime.

<!--
For instance, applying a journal filter reduced the runtime from 40 minutes to 20 seconds (@tbl-evaluation_results).
Therefore, the QuEALS prototype can lead to considerable time and cost savings for researchers by automating the literature retrieval process with Boolean operators.
Without applying filtering, it took 40 minutes to return the final results, whereas with a journal filter applied, the time was reduced to 20 seconds (@tbl-evaluation_results). -->

<!-- Furthermore, it was shown that if the API provides filtering, researchers can apply filters in the prototype's URL method to adapt the outcome of the search to their specific needs.
The *Crossref* API provides different possibilities for filtering and sorting records, like the time range filter or journal filter used in the performance evaluation.
All filter options are described in detail in the *Crossref* API documentation [@CrossrefAPI_docs].
But even if APIs do not offer these options, the BEALS technique can be easily used to emulate these filters by adapting the filter_records_by_term() method or by adding new filter methods.
The search method so far only filters such that only records are included that exactly match the search term, but it could be extended to filter for more fields, like publication date or the publishing journal.
Therefore, the BEALS prototype offers researchers a highly innovative and flexible way of searching *Crossref* and adapting the search to their specific requirements.
The outcomes of the performance evaluation highlight this by showing the efficiency of the prototype and the time savings if user-specific filters are applied. -->

<!-- This not only saves researchers time in searching for the records and extracting the metadata, but also when filtering the records afterwards by ensuring that only very relevant results are returned by the search in the first place.
The evaluation showed that the prototype works correctly, is complete in terms of returning all relevant records, and performs well also with long and complex queries consisting of nested Boolean operators.
Therefore, no false positives or false negatives were identified during the evaluation phase, which emphasizes the value for researchers to achieve reproducible and transparent searches. -->

<!-- The automatization of literature searches ensures that the search process is reproducible and time-efficient when processing large datasets, in contrast to manual searches.
BEALS provides a novel way of overcoming the *Crossref* API's limitations.
This enables significant time savings in literature searches on *Crossref* by offering the possibility to search with Boolean queries. -->

## Contributions

<!--The primary objective of this research was to design and develop the BEALS prototype, which aims to address a critical gap in the functionality of search sources' APIs, specifically those that do not support nested Boolean queries.
Accordingly, this paper aimed to address the following research questions:

**RQ1:** How can the automation of literature searches be improved to reduce costs, effort, and manual operations when retrieving records from search sources?
**RQ2:** How can the limitations of search sources' APIs, particularly the lack of full nested Boolean operator support, be overcome to enable full automation of academic literature searches?-->

With reference to the research questions, we demonstrated that QuEALS can facilitate the automation of academic literature searches even if APIs do not offer support for nested Boolean queries.
It provides the possibility to retrieve literature from the APIs of search systems and reduces manual operations that are often prone to errors, such as adapting search strings to the syntax requirements of each web interface.
The evaluation provides initial evidence that QuEALS is feasible for the examined *Crossref* search scenarios and that filters can substantially improve its runtime performance.
Through the automated literature retrieval, researchers can experience cost and time savings, especially for search systems that have substantial limitations, such as *Crossref*.

The QuEALS technique enables searching *Crossref* with nested Boolean queries, which was previously not possible through either the web interface or with the API.<!-- For *Crossref*, it was so far not possible to search with nested Boolean queries, neither through its web interface nor with the API. The QuEALS technique was developed to emulate nested Boolean queries for academic literature searches for APIs, such as *Crossref*, that do not natively support Boolean operators. -->
QuEALS's filtering methods also enable searches for open compound words like "big data analytics", which is currently not supported by *Crossref*.<!-- Besides emulating the processing of search queries consisting of nested Boolean operators, the *Crossref* API has several other limitations, such as searching for open compound words like "big data analytics", which is currently not supported. -->
With its generalized query format, independent emulators like QuEALS could provide a common query-processing layer across multiple search systems, while source-specific adapters would remain responsible for retrieving records from the respective APIs.
Finally, the QuEALS prototype demonstrates how essential search capabilities can be developed independently without relying on the cooperation of search system providers.

<!--
Therefore, the BEALS technique demonstrated a new way of not having to rely on the functionality of APIs, enabling full automation of the literature retrieval process for all search systems that offer an API with support for simple keyword searches.

Contribution statement:
-  This prototype reduces dependency on the providers of academic search sytems and eliminates the need for complex infrastructure, enabling researchers to actively overcome API limitations and build local capabilities, regardless of whether database providers enhance their APIs.
- compensate for critical capability gaps and make search systems usable for LRs
-->

## Limitations and Future Work

<!-- API dependency and retrieval robustness -->
A limitation of the emulator approach is that QuEALS can address selected shortcomings of search systems, while others remain dependent on the providers [see @al-zubidy_identification_2019; @kruger_search_2020].
For example, inconsistent retrieval behavior and API availability cannot be addressed by QuEALS.
Furthermore, temporary interruptions on the server side or in the local network can disrupt long-running retrieval operations, while API rate limits can reduce performance for large retrievals.<!-- https://crossref.readthedocs.io/en/latest/. *Crossref* enforces a rate limit of 50 requests per second, which makes the prototype less performant, especially for large sets of results. -->
As a result, increasing the robustness of such operations is an important area of ongoing work.
Rather than processing a large retrieval as a single operation, QuEALS could partition searches into smaller batches, for example by publication year, and persist retrieved records and completion information for each batch.
This would allow interrupted searches to resume from the last incomplete batch instead of restarting the entire retrieval process.
We further plan to complement this mechanism with completeness verification by recording the expected and actually retrieved number of records and marking batches as completed only after successful verification.

<!-- Paragraph 2 — Scope of the evaluation -->
The evaluation is limited by the relatively small number of test queries and its primary focus on *Crossref*.
In addition, retrieval completeness was assessed within a restricted setting (comparison with JSIS on *ScienceDirect*), meaning that the results provide evidence of feasibility and promising performance rather than comprehensive validation across academic search contexts.
Future evaluations should therefore examine a broader range of realistic query structures, larger retrieval volumes, and additional search systems and APIs.

<!-- Paragraph 3 — Scope and applicability of the current prototype -->
Finally, the initial functionality of QuEALS focuses on emulating the Boolean operators *AND* and *OR*, is restricted to title searches, and relies on exact-term matching.
Wildcard-based expansions would need to be specified explicitly in the search query.
Accordingly, extending this functionality represents another important direction for future work.
This includes support for additional operators such as *NOT* and proximity operators (*NEAR*, *WITHIN*), further search fields and filters, and wildcard-based term expansion.
QuEALS could also be extended to additional search systems through source-specific adapters, while retaining its generalized query representation and local query processing.
This could standardize selected query capabilities across multiple search sources, although differences in metadata, searchable fields, and API behavior would remain.
Thereby, selected limitations and missing query capabilities of search systems [@gusenbauer_which_2020; @li_academic_2022] could be compensated for through independent emulation rather than requiring corresponding functionality to be implemented by the search-system providers.

<!-- Researchers can extend the prototype's functionality by adding more filters, like limiting the scope of journals based on minor changes to the `build_url()` method if the API already supports it and otherwise integrating it, for example, in the `filter_records_by_term()` method. Moreover, the current limitations connected to the functionality of the prototype in regard to the Boolean operator support can be addressed. As the prototype only supports the most common Boolean operators AND and OR so far, the functionality of the prototype can be extended to support more operators like the Boolean operator NOT or Proximity operators like NEAR or WITHIN.Furthermore, additional search fields such as abstract, author, or full text could be implemented. To allow the search to identify variations of the keywords in the search query, common wildcards such as * or ? could be implemented in the future to provide researchers greater flexibility in enabling both stricter and broader filtering for search terms as needed. 

Refer to GusenbauerHaddaway2021 - stating that QUEALS may be more appropriate for systematic searches than for exploratory ones because exploratory searches require "Low latency for fast navigation through connected space"
As this technique overcomes the search sources' constraints and enables full automation for retrieving literature from the search sources, this prototype can be integrated into other tools to facilitate full automation of the whole Academic Literature Review process.
-->

# Conclusion

<!-- 1. Independent query-processing layer for academic literature searches -->

QuEALS enables researchers to overcome limited API query capabilities when conducting automated literature searches.
Its distinctive contribution is an independent query-processing layer that implements selected search capabilities outside the underlying search system.
This challenges the assumption that advanced query capabilities must be implemented by search-system providers.<!--
 Search systems that currently do not offer APIs should consider implementing an API that supports a basic keyword search, as they otherwise hinder the full automation of the Academic Literature Review search phase [@shakeel_automated_2018]. Furthermore, the API is needed for the BEALS technique to function effectively and extend the search system's capabilities. -->
Instead, if an API supports sufficiently reliable and consistent keyword retrieval, QuEALS can provide additional query-processing functionality on top of comparatively limited native search capabilities.
We demonstrate this approach with a prototype for the *Crossref* API that supports nested queries with *AND* and *OR* operators.
Additional capabilities, such as proximity operators or wildcards, could be implemented in future work.<!--Thereby, researchers can compensate for selected limitations of search systems without having to wait for the respective functionality to be implemented by search-system providers. This independence pertains to query processing: record retrieval continues to depend on the availability, consistency, rate limits, and other constraints of the underlying API infrastructure. -->
The evaluation provides evidence of feasibility and promising performance for the examined scenarios.
Scalability remains a concern for retrievals spanning the global *Crossref* corpus, whereas more realistic, discipline-bounded search scopes substantially reduce retrieval volumes and runtime.
<!-- 
By automating query execution and increasing search flexibility, QuEALS can reduce manual effort and improve database-search efficiency—an increasingly important capability as publication volumes continue to grow [@larsen_understanding_2019].
This will be especially important for researchers in the future, due to the quickly growing amounts of available literature [@larsen_understanding_2019]. -->

<!--
In our view, these advancements are an essential step toward more automated literature-search execution and, more broadly, literature review automation.

As the amount of academic publications grows exponentially [@gusenbauer_age_2021], this step towards automation is significant for conducting "living literature reviews", where it is necessary to evaluate new findings continuously and rapidly.

Furthermore, as the demand for automation in academic literature reviews grows continuously, the QuEALS prototype emerges as a new, practical, and efficient solution for researchers that integrates into existing software and can be adapted to other search systems.
-->

<!-- 2. Modular use across automated and agentic literature review workflows -->

The modular and programmatic design of QuEALS allows its query-processing capabilities to be reused across different literature review tools and workflows. As an open-source artifact, it can be used directly by researchers, integrated into literature review software, and adapted to specific research needs.<!-- Because of its modular design, the BEALS prototype allows for easy integration into existing or new academic research software. This can be used to fully automate the academic literature search process. Additionally, due to the fact that the BEALS prototype is open source, it allows researchers to adapt the prototype to their specific needs. -->
This reuse is particularly relevant for living reviews [@ElliottEtAl2017], where established queries can be rerun with time-based filters that restrict retrieval to records published since the previous search.
More broadly, the same independent query-processing approach could be extended across multiple search systems.
Source-specific adapters could be designed to handle retrieval and API-specific requirements for individual search systems.
In the context of AI-augmented and agentic workflows, QuEALS provides a deterministic execution component for specified search queries.
While agents may support query formulation, refinement, and workflow orchestration, specified search queries can be delegated to QuEALS for deterministic and reproducible execution.
QuEALS and agentic approaches are therefore complementary rather than competing.

<!--

**Query.selects() method from the search-query Python package:**
``` {.python caption="Correnctness Evaluation (Query.selects() method)" #lst:selects}
    def selects(self, *, record_dict: dict) -> bool:
        """Indicates whether the query selects a given record."""

        if self.value == Operators.NOT:
            return not self.children[0].selects(record_dict=record_dict)

        if self.value == Operators.AND:
            return all(x.selects(record_dict=record_dict) for x in self.children)

        if self.value == Operators.OR:
            return any(x.selects(record_dict=record_dict) for x in self.children)

        assert not self.operator

        if self.search_field is None:
            raise ValueError("Search field not set")

        if self.search_field.value == Fields.TITLE:
            field_value = record_dict.get("title", "").lower()
        elif self.search_field.value == Fields.ABSTRACT:
            field_value = record_dict.get("abstract", "").lower()
        else:
            raise ValueError(f"Invalid search field: {self.search_field}")

        value = self.value.lower().lstrip('"').rstrip('"')

        # Handle wildcards
        if "*" in value:
            pattern = re.compile(value.replace("*", ".*").lower())
            match = pattern.search(field_value)
            return match is not None

        # Match exact word
        return value.lower() in field_value
```

\pagebreak

**Performance Evaluation Use Case 1.1 BEALSCrossref.build_url() method:**
``` {.python caption="Use Case 1.1 BEALSCrossref.buildURL() method" #lst:eval_perfrom_UC1_1_url}
    def build_url(self, query: str) -> str:
        """Build query url."""
        query = query.replace(" ", "+")
        filter_date = "filter=from-pub-date:2015-01-01"
        url = self._api_url + "works?" + "query.title=%22" + query + "%22" + "&" + filter_date
        return url
```

**Performance Evaluation Use Case 1.2 BEALSCrossref.build_url() method:**
``` {.python caption="Use Case 1.2 BEALSCrossref.buildURL() method" #lst:eval_perfrom_UC1_2_url}
    def build_url(self, query: str) -> str:
            """Build query url."""
            query = query.replace(" ", "+")
            filter = "filter=issn:0167-9236,issn:0960-085X,issn:0378-7206,
                      issn:1471-7727,issn:1350-1917,issn:1047-7047,issn:1536-9323,
                      issn:0268-3962,issn:0742-1222,issn:0963-8687,issn:0276-7783"
            url = self._api_url + "works?"
                    + filter + "&"
                    + "query.title=%22" + query + "%22"
            return url
```

*Note:* No spaces or line breaks are allowed in the filter variable (listing @lst:eval_perfrom_UC1_2_url), they were just added here for better readability.


 **JSIS Journal search**

![Completeness Evaluation JSIS search 1 \label{fig-JSIS_search_1}](figures/JSIS_search_1.png){width=100%}

*@fig-JSIS_search_1: Completeness Evaluation JSIS search 1.
Accessed on January 17, 2025, from [*ScienceDirect*](https://www.sciencedirect.com/search?title=%28strategy%20OR%20strategic%29%20AND%20%28technology%20OR%20digital%29&pub=The%20Journal%20of%20Strategic%20Information%20Systems&cid=271674).*

**Completeness evaluation (excluded records)**

|      |       Record (DOI, Title)                    |
|:---------------|:------------------------------------------------|
| **DOI** | DOI: https://doi.org/10.1016/0963-8687(92)90040-4 |
| **Title in JSIS** | Creating a business-based it strategy: Unicorn Applied Information Technology 14 A.
Brown (Editor) Chapman & Hall, London, 1992 305 pp, £65.00 ISBN 0-412-45910-8  |
| **Title in Crossref** | Creating a business-based it strategy |
: JSIS Record filtered out Use Case 1 (different title) \label{tab-evaluation_completeness_filter_UC1_title}

|  Record    |         Title                       |
|:----------|:------------------------------------------------|
| **Record 1** | Organizational buyers’ assimilation of B2B platforms: Effects of IT-enabled **service** functionality  |
| **Record 2** | Developing and maintaining clients’ trust through institutional mechanisms in online service **markets** for digital entrepreneurs: A process model |
| **Record 3** | Reconceptualizing **platforms** in information systems research through the lens of service-dominant logic |
| **Record 4** | Exploring the boundaries and processes of digital **platforms** for knowledge work: A review of information systems research |
: JSIS Records filtered out Use Case 2 (exact term) \label{tab-evaluation_completeness_filter_UC2_term}

|  Record    |         Title                       |
|:----------|:------------------------------------------------|
| **Record 1** | Expertise and innovation: Information technology **strategies** in the financial services sector: R Fincham, J Fleck, R Proctor, H Scarbrough, M Tierney and R Williams Oxford University Press (1994) 334 pp £35.00 ISBN 0 198289049  |
| **Record 2** | Title: Information technology and information systems perspectives on business **strategies** |
: JSIS Records filtered out Use Case 1 (exact term) \label{tab-evaluation_completeness_filter_UC1_term}
-->
<!--

# Digital appendix

The source code of the BEALS prototype for Crossref is available through the following GitHub repository: https://github.com/annaglr/search-query.git

BEALS prototype evaluation repository: https://github.com/annaglr/beals-crossref-evaluation.git

Search-query source code [@ernst_search-query]: https://github.com/CoLRev-Environment/search-query.git -->

# Digital Appendix

The evaluations are available on GitHub: [https://github.com/fs-ise/beals-crossref-evaluation](https://github.com/fs-ise/beals-crossref-evaluation).

# References

::: {#refs custom-style="Bibliography"}
:::

[^1]: [https://api.crossref.org/swagger-ui/index.html#/Works/get_works](https://api.crossref.org/swagger-ui/index.html#/Works/get_works)
[^2]: [https://community.crossref.org/t/crossref-api-questions-test-queries-example/999](https://community.crossref.org/t/crossref-api-questions-test-queries-example/999)
[^3]: [https://community.crossref.org/t/advanced-set-boolean-operators/4596](https://community.crossref.org/t/advanced-set-boolean-operators/4596)
[^4]: [https://github.com/CrossRef/rest-api-doc/issues/135](https://github.com/CrossRef/rest-api-doc/issues/135)
[^6]: [https://gitlab.com/crossref/issues/-/work_items/135](https://gitlab.com/crossref/issues/-/work_items/135)
