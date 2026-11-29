---
name: candidature
description: "Générer un dossier de candidature complet (CV adapté + lettre de motivation + analyse de correspondance) à partir d'une offre déposée dans offres/*.txt. Usage : /candidature offres/<slug>.txt"
---

# Dossier de candidature à partir d'une offre

Utilise ce skill quand l'utilisateur fournit une offre d'emploi (fichier `offres/<slug>.txt` ou texte
collé) et veut un CV adapté et une lettre de motivation. Fournir l'offre vaut demande explicite de
créer les fichiers décrits ci-dessous. Si plusieurs offres sont fournies, les traiter une par une,
chacune dans son propre dossier. Répondre en français, sauf demande contraire.

## Sources autorisées (seules sources de faits)

1. CV maître de la langue de sortie : `src/fr/azgFr.tex` ou `src/en/azgEn.tex`.
2. `ressources/profil.md` : informations complémentaires confirmées par la candidate.
3. Le texte de l'offre.
4. Les précisions données par l'utilisateur dans la conversation.

Tout ce qui n'est pas dans ces sources est inconnu. N'utilise ni recherche web ni connaissances
supposées sur l'entreprise, sauf si l'utilisateur le demande.

## Étapes

### 1. Préparer

- `slug` = nom du fichier d'offre sans extension. Si l'offre est collée : créer
  `offres/<aaaa-mm>-<entreprise>-<poste>.txt` (minuscules, sans accents ni espaces) et l'y enregistrer.
- Dossier de sortie : `candidatures/<slug>/`. S'il existe déjà, ne rien écraser : demander s'il faut
  créer une nouvelle version (`candidatures/<slug>-v2/`) ou modifier l'existante.
- Langue de sortie = langue de l'offre, sauf demande contraire.

### 2. Analyser l'offre

Extraire : intitulé, entreprise, lieu, contrat, missions, compétences techniques, outils, langues,
savoir-être, mots-clés récurrents, contact et référence de l'offre s'ils sont indiqués.

### 3. Construire la matrice de correspondance

Pour chaque exigence : `fort` (preuve directe dans les sources), `partiel` (compétence proche ou
transférable, à formuler honnêtement) ou `absent` (ne pas revendiquer). Cette matrice guide le CV et
la lettre.

### 4. Adapter le CV → `candidatures/<slug>/CV_ZGARBUR.tex`

Appliquer le skill `cv-generator`. Copier le CV maître de la langue choisie, puis adapter **uniquement** :

- le titre sous le nom : reprendre l'intitulé de l'offre s'il correspond au parcours, sinon un titre
  proche et exact ;
- l'accroche : 2–3 lignes orientées vers les exigences `fort` ;
- l'ordre et la formulation des puces : placer en tête celles qui répondent à l'offre, reprendre le
  vocabulaire de l'offre lorsqu'il décrit la même réalité, retirer ou fusionner les puces non
  pertinentes pour tenir sur une page ;
- l'ordre des compétences, langues et savoir-être selon l'offre.

Interdits : ajouter une expérience, un outil, une certification, un chiffre ou un niveau de langue
absent des sources ; modifier dates, employeurs ou intitulés de postes occupés. Toute information
utile mais non confirmée s'écrit `\aconfirmer{...}` (affichée en rouge).

Le chemin de la photo reste valable : `\graphicspath` contient déjà `../../ressources/photo/`.

### 5. Rédiger la lettre → `candidatures/<slug>/LM_ZGARBUR.tex` (FR) ou `CoverLetter_ZGARBUR.tex` (EN)

Partir de `src/templates/lm_fr.tex` ou `src/templates/lm_en.tex` et remplacer chaque `%%MARQUEUR%%`.
Appliquer le skill `cover-letter`. Une page, 250–350 mots :

1. Accroche : poste visé, référence éventuelle, lien entre le parcours et le poste.
2. Preuves : 2–3 exigences `fort` illustrées par des faits précis du CV.
3. Apport pour l'entreprise : uniquement à partir de ce que dit l'offre ; une exigence `partiel` se
   formule comme capacité transférable, jamais comme expérience acquise.
4. Conclusion : disponibilité pour un entretien.

Destinataire, date, motivations personnelles et disponibilité : utiliser l'offre ou
`ressources/profil.md`, sinon `\aconfirmer{...}`. Échapper les caractères LaTeX spéciaux
(`& % $ # _`).

### 6. Produire l'analyse → `candidatures/<slug>/analyse.md`

- Résumé de l'offre (5 lignes maximum).
- Matrice de correspondance (tableau exigence / niveau / preuve).
- Modifications apportées au CV.
- Liste des `\aconfirmer` et questions à poser à la candidate.
- Points faibles éventuels et conseils pour l'entretien.

### 7. Compiler et vérifier

Lancer `make candidature SLUG=<slug>`. Vérifier : compilation sans erreur, **une page** pour le CV et
pour la lettre (`pdfinfo`), pas de `Overfull \hbox` notable. Si le CV dépasse une page, condenser les
puces les moins pertinentes plutôt que réduire la police.

### 8. Relecture indépendante

Lancer l'agent `cv_reviewer` comme sous-agent (contexte séparé, lecture seule) en lui donnant
l'offre, le CV maître, `ressources/profil.md`, le CV adapté et la lettre. Lui demander de signaler
toute affirmation non étayée par les sources et les exigences de l'offre mal couvertes. Corriger
les points fondés, puis recompiler.

Contrôle final : relire chaque affirmation du CV et de la lettre et vérifier qu'elle provient d'une
source autorisée.

## Restitution

Répondre brièvement : chemins des PDF, niveau de correspondance qualitatif, trois principaux
ajustements, éléments à confirmer. Ne jamais modifier les CV maîtres dans ce workflow ; proposer
plutôt d'ajouter l'information confirmée dans `ressources/profil.md` ou dans les CV maîtres.
