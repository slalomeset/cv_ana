# CV & candidatures

## Générer une candidature à partir d'une offre

1. Copier le texte de l'offre dans `offres/<slug>.txt`, par exemple
   `offres/2026-12-lactalis-adv-export.txt`.
2. Dans Copilot Chat, lancer l'une des options :
   - `/candidature offres/<slug>.txt` (skill `.github/skills/candidature/`) ;
   - ou simplement : « génère la candidature pour offres/<slug>.txt ».

   Le dossier est ensuite relu par l'agent **cv_reviewer** (lecture seule).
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

## Organisation Copilot

- `.github/copilot-instructions.md` : règles permanentes (sources de vérité, ne rien inventer).
- `.github/skills/` : savoir-faire, invocable par `/nom` — `candidature` (workflow complet), qui
  s'appuie sur `cv-generator`, `cover-letter` et `cv-review`.
- `.github/agents/cv_reviewer.agent.md` : seul agent, relecteur indépendant en lecture seule.

Ajouter un skill pour toute nouvelle méthode ; n'ajouter un agent que s'il faut restreindre les
outils, isoler le contexte ou changer de modèle.

## Commandes

| Commande | Effet |
| --- | --- |
| `make candidature SLUG=<slug>` | Compile un dossier et vérifie qu'il tient sur une page |
| `make masters` | Compile les CV maîtres |
| `make` | Compile tout |
| `make clean` | Supprime les fichiers auxiliaires LaTeX |
