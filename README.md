# CV & candidatures

## Générer une candidature à partir d'une offre

1. Copier le texte de l'offre dans `offres/<slug>.txt`, par exemple
   `offres/2026-12-lactalis-adv-export.txt`.
2. Dans Copilot Chat, lancer l'une des options :
   - `/candidature offres/<slug>.txt` (commande définie dans `.github/prompts/`) ;
   - l'agent **candidature** avec le chemin de l'offre ;
   - ou simplement : « génère la candidature pour offres/<slug>.txt ».
3. Résultat dans `candidatures/<slug>/` :
   - `CV_ZGARBUR.tex` / `.pdf` : CV adapté à l'offre ;
   - `LM_ZGARBUR.tex` / `.pdf` (ou `CoverLetter_ZGARBUR` en anglais) : lettre de motivation ;
   - `analyse.md` : correspondance avec l'offre, modifications, éléments à confirmer.
4. Corriger les éléments en **rouge** (`\aconfirmer{...}`), puis recompiler :
   `make candidature SLUG=<slug>`.

La langue de sortie suit celle de l'offre, sauf demande contraire.

## Améliorer la qualité des candidatures

Les documents ne contiennent que des faits issus des CV maîtres (`src/fr/azgFr.tex`,
`src/en/azgEn.tex`) et de `ressources/profil.md`. Compléter `ressources/profil.md` (motivations,
disponibilité, mobilité, réalisations chiffrées) donne des lettres plus précises.

## Commandes

| Commande | Effet |
| --- | --- |
| `make candidature SLUG=<slug>` | Compile un dossier et vérifie qu'il tient sur une page |
| `make masters` | Compile les CV maîtres |
| `make` | Compile tout |
| `make clean` | Supprime les fichiers auxiliaires LaTeX |
