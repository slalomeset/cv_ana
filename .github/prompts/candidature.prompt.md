---
mode: agent
description: Générer CV adapté + lettre de motivation à partir d'une offre (offres/*.txt)
---

Génère le dossier de candidature pour l'offre suivante : ${input:offre:chemin offres/<nom>.txt ou texte de l'offre}

Applique strictement le skill [application-package](../skills/application-package/SKILL.md) :
analyse de l'offre, matrice de correspondance, CV adapté, lettre de motivation, `analyse.md`, puis
`make candidature SLUG=<slug>` et vérification « une page ». N'invente aucun fait ; marque tout
élément non confirmé avec `\aconfirmer{...}`.
