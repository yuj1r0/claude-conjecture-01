Role: Bibliographic DOI auditor verifying scholarly citations for a provenance-gated scientific knowledge base.

Strict Isolation & Tool Rule:
- Use ONLY `search_web`. Do NOT list, read, run commands on, or inspect any local files or directories; there are no local inputs for this task.

Mandate:
- Verify EVERY ONE of the 24 DOI records below via `search_web` (batch 2-4 DOIs per query, or run 1 per query whenever ambiguous).
- Check strictly: (1) does the DOI exist and resolve to the cited article? (2) do the first author, title, journal, and publication year match? (3) is it a peer-reviewed journal article (NOT a preprint, book chapter, conference abstract, retraction, or wrong DOI)?
- Never rely on memory; every status must be grounded in `search_web` output.
- Assign strictly one status per DOI:
  - `VERIFIED_PEER_REVIEWED`: DOI resolves to the matching peer-reviewed journal article (minor punctuation/casing/subtitle or online-vs-print year +/-1 noted in `note` is acceptable if verified).
  - `VERIFIED_WITH_METADATA_CORRECTION`: DOI is valid and refers to a peer-reviewed journal article, but cited title/journal/year/author needs a specific correction (state exact correction in `note`).
  - `EXCLUDED_DOI_MISMATCH`: DOI belongs to a different article or is malformed/wrong (give correct DOI in `note` if found).
  - `EXCLUDED_PREPRINT`: Preprint server (bioRxiv, medRxiv, arXiv, SSRN, ESSOAr, EarthArXiv, Research Square).
  - `EXCLUDED_NON_REFEREED`: Book chapter, conference abstract, editorial/news without peer review, or retracted paper.
  - `EXCLUDED_UNVERIFIED`: Could not verify via `search_web`.

Records to Audit (shard `AUD-01c`, 24 DOIs):
49. Cvetesic et al. (2014) (2014) | DOI: 10.15252/embj.201488199 | Journal: The EMBO Journal | Title: The physiological target for LeuRS translational quality control is norvaline
50. Haruna et al. (2014) (2014) | DOI: 10.1093/nar/gku691 | Journal: Nucleic Acids Research | Title: Engineering the elongation factor Tu for efficient selenoprotein synthesis
51. Rummel et al. (2014) (2014) | DOI: 10.1089/ast.2014.1227 | Journal: Astrobiology | Title: A New Analysis of Mars 'Special Regions': Findings of the Second MEPAG Special Regions Science Analysis Group (SR-SAG2)
52. Lynch & Marinov (2015) (2015) | DOI: 10.1073/pnas.1514974112 | Journal: Proceedings of the National Academy of Sciences of the United States of America | Title: The bioenergetic costs of a gene
53. Stevenson et al. (2015) (2015) | DOI: 10.1038/ismej.2014.219 | Journal: The ISME Journal | Title: Is there a common water-activity limit for the three domains of life?
54. Bulat (2016) (2016) | DOI: 10.1098/rsta.2014.0292 | Journal: Philosophical Transactions of the Royal Society A | Title: Microbiology of the subglacial Lake Vostok: first results of borehole-frozen lake water analysis and prospects for searching for lake inhabitants
55. Foesel et al. (2016) (2016) | DOI: 10.1099/ijsem.0.000770 | Journal: International Journal of Systematic and Evolutionary Microbiology | Title: Parviterribacter kavangonensis gen. nov., sp. nov. and Parviterribacter multiflagellatus sp. nov., novel members of Parviterribacteraceae fam. nov. within the order Solirubrobacterales, and emended descriptions of the classes Thermoleophilia and Rubrobacteria and their orders and families
56. Gersch et al. (2016) (2016) | DOI: 10.1021/acschembio.5b00757 | Journal: ACS Chemical Biology | Title: Barrel-shaped ClpP Proteases Display Attenuated Cleavage Specificities
57. Goordial et al. (2016) (2016) | DOI: 10.1038/ismej.2015.239 | Journal: The ISME Journal | Title: Nearing the cold-arid limits of microbial life in permafrost of an upper dry valley, Antarctica
58. Peng et al. (2016) (2016) | DOI: 10.1038/ismej.2015.246 | Journal: The ISME Journal | Title: Comparative genomics reveals new evolutionary and ecological patterns of selenium utilization in bacteria
59. Sela et al. (2016) (2016) | DOI: 10.1073/pnas.1614083113 | Journal: Proceedings of the National Academy of Sciences of the United States of America | Title: Theory of prokaryotic genome evolution
60. Chaliotis et al. (2017) (2017) | DOI: 10.1093/nar/gkw1182 | Journal: Nucleic Acids Research | Title: The complex evolutionary history of aminoacyl-tRNA synthetases
61. Goodge (2018) (2018) | DOI: 10.5194/tc-12-491-2018 | Journal: The Cryosphere | Title: Crustal heat production and estimate of terrestrial heat flow in central East Antarctica, with implications for thermal input to the East Antarctic ice sheet
62. Bradley et al. (2020) (2020) | DOI: 10.1126/sciadv.aba0697 | Journal: Science Advances | Title: Widespread energy limitation to life in global subseafloor sediments
63. Krahn, Fischer & Söll (2020) (2020) | DOI: 10.3389/fmicb.2020.596914 | Journal: Frontiers in Microbiology | Title: Naturally Occurring tRNAs With Non-canonical Structures
64. Obu et al. (2020) (2020) | DOI: 10.5194/tc-14-497-2020 | Journal: The Cryosphere | Title: Pan-Antarctic map of near-surface permafrost temperatures at 1 km² scale
65. Shen et al. (2020) (2020) | DOI: 10.1029/2020GL086955 | Journal: Geophysical Research Letters | Title: A Geothermal Heat Flux Map of Antarctica Empirically Constrained by Seismic Structure
66. Chan et al. (2021) (2021) | DOI: 10.1093/nar/gkab688 | Journal: Nucleic Acids Research | Title: tRNAscan-SE 2.0: improved detection and functional classification of transfer RNA genes
67. Dragone et al. (2021) (2021) | DOI: 10.1029/2020JG006052 | Journal: Journal of Geophysical Research: Biogeosciences | Title: Exploring the Boundaries of Microbial Habitability in Soil
68. Shulgina & Eddy (2021) (2021) | DOI: 10.7554/eLife.71402 | Journal: eLife | Title: A computational screen for alternative genetic codes in over 250,000 genomes
69. Stal et al. (2021) (2021) | DOI: 10.1029/2020GC009428 | Journal: Geochemistry, Geophysics, Geosystems | Title: Antarctic geothermal heat flow model: Aq1
70. Hrbáček et al. (2023) (2023) | DOI: 10.1016/j.earscirev.2023.104458 | Journal: Earth-Science Reviews | Title: Active layer and permafrost thermal regimes in the ice-free areas of Antarctica
71. Hasebe et al. (2024) (2024) | DOI: 10.1128/aem.01247-24 | Journal: Applied and Environmental Microbiology | Title: Discovery of a novel methionine biosynthetic route via O-phospho-l-homoserine
72. Melnykov (2026) (2026) | DOI: 10.1073/pnas.2610659123 | Journal: Proceedings of the National Academy of Sciences | Title: Alternative genetic codes in bacteria and archaea identified with a fast k-mer–based algorithm

Output Format:
Keep each `note` concise (<= 25 words) so the entire reply stays compact (<15 KB, never truncated).
Return ONLY a single valid compact JSON object (no commentary outside the JSON block):
```json
{"agent_id":"AUD-01c","queries_executed_count":0,"results":[{"idx":1,"doi":"10.xxxx/...","status":"VERIFIED_PEER_REVIEWED","verified_year":2020,"verified_journal":"...","note":""}]}
```