# The task to convert the ensembl gene IDs into the gene symbols , we need 5 packages for it
# Biomart platform  , where we performed our analysis and got the csv file downloaded

# convert the Ensembl IDs into gene symbol in R
# 3 ways to convert it - biomart R package , Annotables , annotationsdbi
# we need few packages  - biomart , annotables , org.Hs.eg.db , EnsDb.Hsapiens.v86 , tidyverse

# installing  the packages
install.packages(c("tidyverse", "annotables"))
install.packages("annotables")
available.packages()["annotables", ]



install.packages("BiocManager")
# installing the bioconductor packages -
BiocManager::install(c(
  "biomaRt",
  "org.Hs.eg.db",
  "EnsDb.Hsapiens.v86"
))

# Loading the libraries

library(biomaRt)
library(org.Hs.eg.db)
library(EnsDb.Hsapiens.v86)
library(tidyverse)

# input list of Ensembl IDs - we need to read the ensembl gene ids

ensembl.ids <- read.csv("biomart_humanIDs_csv.txt", header = FALSE)
colnames(ensembl.ids) <- c("ENSEMBL_ID")

# Method 1: Using biomaRt (online, latest Ensembl)
# =====================================================

# Connect to Ensembl via biomaRt
ensembl.con <- useEnsembl(biomart = "genes", dataset = "hsapiens_gene_ensembl")

# Map Ensembl IDs to gene symbols-
biomart_map<- getBM( attributes = c('ensembl_gene_id' , 'external_gene_name'),
                     filters = 'ensembl_gene_id' ,
                     values = ensembl.ids$ENSEMBL_ID ,
                     mart = ensembl.con )
head(biomart_map)
# getBM() = "get BioMart data"
# This function retrieves specific information from Ensembl
# attributes = what information you want returned
# ensembl_gene_id → Ensembl ID
# external_gene_name → gene symbol (e.g., TP53)
# filters = which column in Ensembl you want to MATCH
# Here we say: match rows based on Ensembl gene ID
# values = the actual IDs you want to search for
# These come from your input file
# mart = which database connection to use
# (the Ensembl human dataset we created above)

# biomart_map now contains a table like:
# Ensembl_ID     Gene_symbol
# ENSG000001...  TP53
# ENSG000002...  BRCA1


# Method 2
#Using org.Hs.eg.db (OFFLINE annotation)

library(AnnotationDbi)   # required for mapIds()

# mapIds() maps one indentifier to another ( Database to use , input IDs ot convert , type of IDs , what we convert to )
orgdb_map <- mapIds( org.Hs.eg.db ,
                      keys = ensembl.ids$ENSEMBL_ID,
                      keytype = 'ENSEMBL',
                      column = 'SYMBOL')
# convert the named vector orgdb_map into a dataframe -
org_map_df <- data.frame( ENSEMBL_ID = names(orgdb_map) ,
                          SYMBOL = as.vector(orgdb_map) ,
                          stringsAsFactors = FALSE )
head(org_map_df)

# Method 3 - Using EnsDb.Hsapiens.v86 (OFFLINE Ensembl)

ensdb_map <- mapIds(EnsDb.Hsapiens.v86,
                    keys = ensembl.ids$ENSEMBL_ID,
                    keytype = 'GENEID',
                    column = 'SYMBOL')

# Convert to data frame
ensdb_map_df <- data.frame(
  ENSEMBL_ID = names(ensdb_map),
  SYMBOL = as.vector(ensdb_map),
  stringsAsFactors = FALSE)

# ensb_map (Ensembl annotation database (version 86) , IDs to convert , # Input ID type in this database , # Convert to gene symbol )

head(ensdb_map_df)


