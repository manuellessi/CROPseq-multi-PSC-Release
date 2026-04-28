#!/bin/bash
#SBATCH --job-name=CROPseq_count_5p_merged
#SBATCH --output=CROPseq_count_5p_merged.out
#SBATCH --error=CROPseq_count_5p_merged.err
#SBATCH --time=48:00:00
#SBATCH --cpus-per-task=16
#SBATCH --mem=256G

# Write libraries CSV
cat <<EOF > CROPseq_libraries.csv
fastqs,sample,library_type
/project/testa_raw_data/ht_genomics/RITM0027429/250312_A02059_0120_BHWTJWDSXC/raw_fastq,MLE_00002_5GEX,Gene Expression
/project/testa_raw_data/ht_genomics/RITM0027429/250515_A01481_0297_AH2THMDMX2/fastq_raw,MLE_00002_5_G1_LIB,CRISPR Guide Capture
/project/testa_raw_data/ht_genomics/RITM0027429/250515_A01481_0297_AH2THMDMX2/fastq_raw,MLE_00002_5_G2_LIB,CRISPR Guide Capture

EOF

# Load Cell Ranger module (if required on your cluster)
# module load cellranger/9.0.1

# Run Cell Ranger Count
~/Ref/cellranger-9.0.1/cellranger count \
--id=CROPseq_count_5p_merged_bothguides \
--transcriptome=~/Ref/refdata-gex-GRCh38-2020-A \
--libraries=CROPseq_libraries.csv \
--feature-ref=~/Ref/feature_reference_combinatorial.csv \
--create-bam true \
--localcores=16 \
--localmem=256

