# BiG-Scape-project-BIOL-589
GitHub repo for the independent project in BIOL_589
BiG-SCAPE Analysis | BIOL 589 

## Project Overview
This project focuses on comparing biosynthetic gene clusters (BGCs) across different genera of endophytic Actinobacteria using BiG-SCAPE (Biosynthetic Gene Similarity Clustering and Prospecting Engine).
The analysis includes 45 bacterial genomes containing 1,113 BGC regions identified using antiSMASH. The goal is to investigate BGC diversity, identify gene cluster families (GCFs), and explore similarities in biosynthetic potential across different bacterial genera.

## Software and Requirements
The analysis was performed on Washington State University's Kamiak high-performance computing cluster (HPCC). For details on software requirements and installations please see "Bigscape_full_run.ipynb" or "Bigscape_full_run.html"

## Input Data
The input consists of antiSMASH-generated GenBank (.gbk) files containing predicted biosynthetic gene cluster regions from 45 sequenced with Illumina and Oxford Nanopore bacterial genomes. 

## Analysis and Usage
BiG-SCAPE was used to compare BGCs based on their biosynthetic domain content, sequence similarity, and organization.
The analysis used a distance cutoff of 0.3, with singleton BGCs included. Additional runs explored different clustering parameters and comparisons with known BGCs from the MIBiG database.
The complete workflow, including installation, configuration, Slurm job submission, commands, troubleshooting, and results, is documented in the accompanying Jupyter notebook / HTML export.

### What are singleton BGCs?

Singletons are BGCs that don't group with any other BGCs at the selected cutoff of 0.3. This doesn't necessarily mean they're unique, just that no other BGCs in the dataset are similar enough to form a cluster with them. I included singletons so that all detected BGCs would be represented in the analysis.


## Output
BiG-SCAPE generates several types of output files, including:
* `.network` — BGC similarity networks.
* `.tsv` — BGC annotations and GCF assignments.
* `.db` — SQLite database containing analysis results.
* `.html` — Interactive visualization of BiG-SCAPE results.
* `.newick `and `.fasta` — Trees and sequence data associated with GCFs.

The similarity networks can also be imported into Cytoscape for further visualization and analysis.

## Repository Guide

### Quick Trial Run
The `Trial input data` folder contains antiSMASH-generated GenBank (.gbk) files from two genomes. Feel free to use them to test BiG-SCAPE yourself!

### Jupyter Notebook
The `notebooks` folder contains the complete analysis workflow, including installation, commands, troubleshooting, and results. 

### Slurm Scripts

The `scripts` folder contains the Slurm script used to run BiG-SCAPE on WSU's Kamiak HPC cluster.

### Figures
The  `figures` folder contains BGC similarity network visualizations generated using Cytoscape.

#### How to interpret the BGC similarity network

- **Nodes (circles)** represent individual BGCs.
- **Edges (connecting lines)** indicate similarities between BGCs at the selected distance cutoff of 0.3.
- **Connected groups of nodes** represent BGCs with related biosynthetic features.
- **Isolated nodes (singletons)** represent BGCs without connections to other BGCs at this cutoff, when included in the visualization.

