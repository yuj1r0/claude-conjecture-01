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

Records to Audit (shard `AUD-01a`, 24 DOIs):
1. Kerr (1971) (1971) | DOI: 10.1016/S0021-9258(18)62537-2 | Journal: Journal of Biological Chemistry | Title: O-Acetylhomoserine sulfhydrylase from Neurospora. Purification and consideration of its function in homocysteine and methionine synthesis
2. Yamagata (1971) (1971) | DOI: 10.1093/oxfordjournals.jbchem.a129712 | Journal: Journal of Biochemistry | Title: Homocysteine Synthesis in Yeast: Partial Purification and Properties of O-Acetylhomoserine Sulfhydrylase
3. Ozaki & Shiio (1982) (1982) | DOI: 10.1093/oxfordjournals.jbchem.a133799 | Journal: Journal of Biochemistry | Title: Methionine Biosynthesis in Brevibacterium flavum: Properties and Essential Role of O-Acetylhomoserine Sulfhydrylase
4. Yamagata (1989) (1989) | DOI: 10.1016/0300-9084(89)90016-3 | Journal: Biochimie | Title: Roles of O-acetyl-L-homoserine sulfhydrylases in micro-organisms
5. Tobias et al. (1991) (1991) | DOI: 10.1126/science.1962196 | Journal: Science | Title: The N-end rule in bacteria
6. Asahara et al. (1993) (1993) | DOI: 10.1006/jmbi.1993.1277 | Journal: Journal of Molecular Biology | Title: Recognition Nucleotides of Escherichia coli tRNA(Leu) and its Elements Facilitating Discrimination from tRNA(Ser) and tRNA(Tyr)
7. Hardt et al. (1993) (1993) | DOI: 10.1021/bi00211a014 | Journal: Biochemistry | Title: Role of the D arm and the anticodon arm in tRNA recognition by eubacterial and eukaryotic RNase P enzymes
8. Jakubowski (1995) (1995) | DOI: 10.1074/jbc.270.30.17672 | Journal: Journal of Biological Chemistry | Title: Proofreading in vivo. Editing of homocysteine by aminoacyl-tRNA synthetases in Escherichia coli
9. Asahara et al. (1998) (1998) | DOI: 10.1006/jmbi.1998.2111 | Journal: Journal of Molecular Biology | Title: In vitro selection of RNAs aminoacylated by Escherichia coli leucyl-tRNA synthetase
10. Krüger et al. (1998) (1998) | DOI: 10.1006/jmbi.1998.2196 | Journal: Journal of Molecular Biology | Title: The modification of the wobble base of tRNAGlu modulates the translation rate of glutamic acid codons in vivo
11. Cusack et al. (2000) (2000) | DOI: 10.1093/emboj/19.10.2351 | Journal: The EMBO Journal | Title: The 2 Å crystal structure of leucyl-tRNA synthetase and its complex with a leucyl-adenylate analogue
12. Tocchini-Valentini et al. (2000) (2000) | DOI: 10.1006/jmbi.2000.3694 | Journal: Journal of Molecular Biology | Title: tRNA leucine identity and recognition sets
13. Flynn et al. (2001) (2001) | DOI: 10.1073/pnas.191375298 | Journal: Proceedings of the National Academy of Sciences of the United States of America | Title: Overlapping recognition determinants within the ssrA degradation tag allow modulation of proteolysis
14. Asahara & Uhlenbeck (2002) (2002) | DOI: 10.1073/pnas.052028599 | Journal: Proceedings of the National Academy of Sciences of the United States of America | Title: The tRNA specificity of Thermus thermophilus EF-Tu
15. Marchant et al. (2002) (2002) | DOI: 10.1130/0016-7606(2002)114<0718:FOPGAT>2.0.CO;2 | Journal: Geological Society of America Bulletin | Title: Formation of patterned ground and sublimation till over Miocene glacier ice in Beacon Valley, southern Victoria Land, Antarctica
16. Tang & Tirrell (2002) (2002) | DOI: 10.1021/bi026130x | Journal: Biochemistry | Title: Attenuation of the editing activity of the Escherichia coli leucyl-tRNA synthetase allows incorporation of novel amino acids into proteins in vivo
17. Du & Wang (2003) (2003) | DOI: 10.1093/nar/gkg382 | Journal: Nucleic Acids Research | Title: Tertiary structure base pairs between D- and TpsiC-loops of Escherichia coli tRNA(Leu) play important roles in both aminoacylation and editing
18. Kenniston et al. (2003) (2003) | DOI: 10.1016/S0092-8674(03)00612-3 | Journal: Cell | Title: Linkage between ATP consumption and mechanical unfolding during the protein processing reactions of an AAA+ degradation machine
19. Kminek et al. (2003) (2003) | DOI: 10.1667/0033-7587(2003)159[0722:rlftvo]2.0.co;2 | Journal: Radiation Research | Title: Radiation-dependent limit for the viability of bacterial spores in halite fluid inclusions and on Mars
20. Monciardini et al. (2003) (2003) | DOI: 10.1099/ijs.0.02400-0 | Journal: International Journal of Systematic and Evolutionary Microbiology | Title: Conexibacter woesei gen. nov., sp. nov., a novel representative of a deep evolutionary line of descent within the class Actinobacteria
21. Singleton et al. (2003) (2003) | DOI: 10.1099/ijs.0.02438-0 | Journal: International Journal of Systematic and Evolutionary Microbiology | Title: Solirubrobacter pauli gen. nov., sp. nov., a mesophilic bacterium within the Rubrobacteridae related to common soil clones
22. Dale et al. (2004) (2004) | DOI: 10.1021/bi036290o | Journal: Biochemistry | Title: The Affinity of Elongation Factor Tu for an Aminoacyl-tRNA Is Modulated by the Esterified Amino Acid
23. Price & Sowers (2004) (2004) | DOI: 10.1073/pnas.0400522101 | Journal: Proceedings of the National Academy of Sciences of the United States of America | Title: Temperature dependence of metabolic rates for microbial growth, maintenance, and survival
24. Willerslev et al. (2004) (2004) | DOI: 10.1016/j.cub.2003.12.012 | Journal: Current Biology | Title: Long-term persistence of bacterial DNA

Output Format:
Keep each `note` concise (<= 25 words) so the entire reply stays compact (<15 KB, never truncated).
Return ONLY a single valid compact JSON object (no commentary outside the JSON block):
```json
{"agent_id":"AUD-01a","queries_executed_count":0,"results":[{"idx":1,"doi":"10.xxxx/...","status":"VERIFIED_PEER_REVIEWED","verified_year":2020,"verified_journal":"...","note":""}]}
```