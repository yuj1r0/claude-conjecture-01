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

Records to Audit (shard `AUD-01b`, 24 DOIs):
25. Bacher et al. (2005) (2005) | DOI: 10.1073/pnas.0409064102 | Journal: Proceedings of the National Academy of Sciences of the United States of America | Title: Inhibited cell growth and protein functional changes from an editing-defective tRNA synthetase
26. Liu & Schultz (2006) (2006) | DOI: 10.1038/nbt1254 | Journal: Nature Biotechnology | Title: Recombinant expression of selectively sulfated proteins in Escherichia coli
27. Lobanov et al. (2006) (2006) | DOI: 10.1016/j.tig.2006.05.002 | Journal: Trends in Genetics | Title: Is there a twenty third amino acid in the genetic code?
28. Zhang et al. (2006) (2006) | DOI: 10.1186/gb-2006-7-10-r94 | Journal: Genome Biology | Title: Dynamic evolution of selenocysteine utilization in bacteria: a balance between selenoprotein loss and evolution of selenocysteine from redox active cysteine residues
29. Bidle et al. (2007) (2007) | DOI: 10.1073/pnas.0702196104 | Journal: Proceedings of the National Academy of Sciences of the United States of America | Title: Fossil genes and microbes in the oldest ice on Earth
30. Bockheim et al. (2007) (2007) | DOI: 10.1002/ppp.588 | Journal: Permafrost and Periglacial Processes | Title: Permafrost distribution and active-layer depths in the McMurdo Dry Valleys, Antarctica
31. Fujita et al. (2007) (2007) | DOI: 10.1186/1471-2105-8-225 | Journal: BMC Bioinformatics | Title: Mining prokaryotic genomes for unknown amino acids: a stop-codon-based approach
32. Roy et al. (2007) (2007) | DOI: 10.1093/nar/gkm211 | Journal: Nucleic Acids Research | Title: Structural elements defining elongation factor Tu mediated suppression of codon ambiguity
33. Gur & Sauer (2008) (2008) | DOI: 10.1101/gad.1670908 | Journal: Genes & Development | Title: Recognition of misfolded proteins by Lon, a AAA+ protease
34. Kawakami et al. (2008) (2008) | DOI: 10.1016/j.chembiol.2007.12.008 | Journal: Chemistry & Biology | Title: Messenger RNA-programmed incorporation of multiple N-methyl-amino acids into linear and cyclic peptides
35. Maisonneuve et al. (2008) (2008) | DOI: 10.1128/JB.00588-08 | Journal: Journal of Bacteriology | Title: Carbonylated proteins are detectable only in a degradation-resistant aggregate state in Escherichia coli
36. Graham et al. (2009) (2009) | DOI: 10.1042/BJ20090999 | Journal: Biochemical Journal | Title: Convergent evolution of coenzyme M biosynthesis in the Methanosarcinales: cysteate synthase evolved from an ancestral threonine synthase
37. Koodathingal et al. (2009) (2009) | DOI: 10.1074/jbc.M900783200 | Journal: Journal of Biological Chemistry | Title: ATP-dependent proteases differ substantially in their ability to unfold globular proteins
38. Reddy & Garcia-Pichel (2009) (2009) | DOI: 10.1099/ijs.0.64185-0 | Journal: International Journal of Systematic and Evolutionary Microbiology | Title: Description of Patulibacter americanus sp. nov., isolated from biological soil crusts, emended description of the genus Patulibacter Takahashi et al. 2006 and proposal of Solirubrobacterales ord. nov. and Thermoleophilales ord. nov.
39. Grosjean et al. (2010) (2010) | DOI: 10.1016/j.febslet.2009.11.052 | Journal: FEBS Letters | Title: Deciphering synonymous codons in the three domains of life: co-evolution with specific tRNA modification enzymes
40. Reiter et al. (2010) (2010) | DOI: 10.1038/nature09516 | Journal: Nature | Title: Structure of a bacterial ribonuclease P holoenzyme in complex with tRNA
41. Samarkin et al. (2010) (2010) | DOI: 10.1038/ngeo847 | Journal: Nature Geoscience | Title: Abiotic nitrous oxide emission from the hypersaline Don Juan Pond in Antarctica
42. Vieira et al. (2010) (2010) | DOI: 10.1002/ppp.685 | Journal: Permafrost and Periglacial Processes | Title: Thermal state of permafrost and active-layer monitoring in the Antarctic: Advances during the International Polar Year 2007–2009
43. Park et al. (2011) (2011) | DOI: 10.1126/science.1207203 | Journal: Science | Title: Expanding the Genetic Code of Escherichia coli with Phosphoserine
44. Palencia et al. (2012) (2012) | DOI: 10.1038/nsmb.2317 | Journal: Nature Structural & Molecular Biology | Title: Structural dynamics of the aminoacylation and proofreading functional cycle of bacterial leucyl-tRNA synthetase
45. Clarke et al. (2013) (2013) | DOI: 10.1371/journal.pone.0066207 | Journal: PLOS ONE | Title: A Low Temperature Limit for Life on Earth
46. Fujino et al. (2013) (2013) | DOI: 10.1021/ja309570x | Journal: Journal of the American Chemical Society | Title: Reevaluation of the D-amino acid compatibility with the elongation event in translation
47. Lacelle et al. (2013) (2013) | DOI: 10.1016/j.gca.2013.06.032 | Journal: Geochimica et Cosmochimica Acta | Title: Excess ground ice of condensation–diffusion origin in University Valley, Dry Valleys of Antarctica: evidence from isotope geochemistry and numerical modeling
48. Vass & Chien (2013) (2013) | DOI: 10.1073/pnas.1311302110 | Journal: Proceedings of the National Academy of Sciences of the United States of America | Title: Critical clamp loader processing by an essential AAA+ protease in Caulobacter crescentus

Output Format:
Keep each `note` concise (<= 25 words) so the entire reply stays compact (<15 KB, never truncated).
Return ONLY a single valid compact JSON object (no commentary outside the JSON block):
```json
{"agent_id":"AUD-01b","queries_executed_count":0,"results":[{"idx":1,"doi":"10.xxxx/...","status":"VERIFIED_PEER_REVIEWED","verified_year":2020,"verified_journal":"...","note":""}]}
```