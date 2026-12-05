# Dépôt CV et candidatures d'Anisoara ZGARBUR

- CV maîtres (source de vérité) : `src/fr/azgFr.tex`, `src/en/azgEn.tex`.
- Faits complémentaires confirmés : `ressources/profil.md`.
- Modèles de lettre : `src/templates/lm_fr.tex`, `src/templates/lm_en.tex`.
- Offres d'emploi en entrée : `offres/<slug>.txt`.
- Dossiers générés : `candidatures/<slug>/` (CV adapté, lettre, `analyse.md`, PDF).
- Compilation : `make candidature SLUG=<slug>` (vérifie aussi que chaque PDF fait une page), `make masters`, `make clean`.

Quand une offre est fournie, appliquer le skill `candidature` (`/candidature`). Ne jamais inventer
d'expérience, de chiffre, d'outil, de niveau ou de motivation : utiliser `\aconfirmer{...}` pour
tout élément non confirmé.

Commits : ne jamais ajouter de trailer `Co-authored-by` (ni aucune mention de co-auteur) dans les
messages de commit.
