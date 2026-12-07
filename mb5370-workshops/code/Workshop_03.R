library(tidyverse)

rl_data <- read_tsv(
  "~/mb5370-workshops/read_lengths.txt",
  col_names = c("id", "length"),
  show_col_types = FALSE
)

ggplot(rl_data, aes(x=length/1000)) + 
  geom_histogram(binwidth = 2) +
  xlab("Read Length Kb") + ylab("Number of Reads")

total_len <- sum(rl_data$length)

rl_data |> 
  arrange(desc(length)) |> 
  mutate(cumsum = cumsum(length)) |> 
  filter(cumsum>total_len/2) |> 
  head(n=1)

gc <- readr::read_tsv(
  "~/mb5370-workshops/assembly_check/assembly.gc.tsv",
  col_names = c("#seq_name", "length", "GC")
)

info <- readr::read_tsv(
  "~/mb5370-workshops/flye_metagenome/mock/assembly_info.txt"
)

gc_info <- info |> 
  left_join(gc)

gc_info |> 
  ggplot(aes(x=GC)) + geom_histogram() + ylab("Number of contigs")

gc_info |> 
  filter(GC<0.8) |> 
  filter(cov.<25) |> 
  ggplot(aes(x=GC,y=cov.)) + geom_point(aes(size=length)) + ylab("Coverage depth")

library(ggrepel)

gc_info |> 
  filter(GC<0.8) |> 
  filter(cov.<25) |> 
  ggplot(aes(x=GC,y=cov.)) + geom_point(aes(size=length)) + geom_label_repel(aes(label=`#seq_name`))
