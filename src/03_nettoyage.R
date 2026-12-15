#netoyage donnees
loto <- loto_raw |>
  mutate(
    date_de_tirage = lubridate::dmy(date_de_tirage), # conversion en format date
    annee_numero_de_tirage = paste0(
      year(date_de_tirage),
      stringr::str_sub(as.character(annee_numero_de_tirage), -3)
    )
  ) |>
  rename(id = annee_numero_de_tirage)

#enleve espaces car 2 colonnes lundi mais une avec un espace
loto$jour_de_tirage <- stringr::str_trim(loto$jour_de_tirage)

loto |>
  select(
    -contains("second tirage"),
    -contains("codes gagnants"),
    -"date_de_forclusion",
    -"numero_7",
    -contains("50"),
    - "devise"
  )

write_csv2(loto,"loto.csv")

# Export loto nettoye
aws.s3::s3write_using(
  loto,
  FUN = readr::write_csv2,
  object = "/work/projet-stat-1a-groupe-38-test/loto.csv",   #my_folder/BPE_ENS.csv
  bucket = "rachel",
  opts = list("region" = "")
)

