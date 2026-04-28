
<h2>📁 Folder Structure</h2>

<h3><code>Notebooks</code></h3>
<ul>
  <li>
    <code>run_cellranger_count_3p.sh</code> and
    <code>run_cellranger_count_5p.sh</code> contain Cell Ranger commands used for
    read alignment to a custom reference for 3′ and 5′ sequencing runs.
  </li>
  <li>
    Notebooks labeled <code>0_</code> to <code>5_</code> represent the main stages
    of analysis performed on this dataset and described in the manuscript.
  </li>
  <li>
    <code>6_Figure5.ipynb</code> reproduces Figure 5C, 5D, 5E, 5F.
  </li>
</ul>

<h3><code>Output</code></h3>
<p>
  Contains <code>DEGS_Vs_INTERGENIC.csv</code>, which reports the top differentially
  enriched genes for each target knockout, normalized against intergenic controls
  and filtered for |LFC| &gt; 1 and adjusted p-value &lt; 0.05.
</p>

<h3><code>References</code></h3>
<p>
  <code>feature_reference_combinatorial.csv</code> contains the feature barcode
  reference used to assign single-cell transcriptomes to sgRNAs, as described in
  <code>run_cellranger_count_3p.sh</code> and
  <code>run_cellranger_count_5p.sh</code>.
</p>
