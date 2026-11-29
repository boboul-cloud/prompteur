# bobprompt — mise à jour 2.0.1 (à saisir dans App Store Connect)

Version **2.0.1**, build **9** · identifiant du bundle `com.bobprompt.app`.

Correctif : sur Mac (l'app iPad installée depuis l'App Store sur un Mac à
puce Apple), la 2.0 se fermait dès qu'on ouvrait un texte. Rien d'autre ne
change.

AgentDouble ne traite pas les apps déjà publiées : cette feuille sert à
saisir la mise à jour **à la main**. Chaque bloc se copie tel quel (texte
brut, sans mise en forme).

## 1. Ce qui change dans la fiche

| Champ | À faire |
|---|---|
| Nouveautés | **à remplir** (section 2) |
| Notes pour l'examinateur | à remplacer (section 3) |
| Texte promotionnel | inchangé (celui de la 2.0) |
| Description | inchangée |
| Sous-titre | inchangé |
| Mots-clés | inchangés |
| Captures | **inchangées** : l'interface est la même ; la version 2.0.1 reprend d'elle-même les 12 captures de la 2.0 |
| Achat intégré | inchangé (`com.bobprompt.premium`, 2,99 €) |
| Confidentialité, classification par âge | inchangées |
| URL assistance / confidentialité | inchangées |

## 2. Nouveautés (238/4000)

```
Correction pour Mac : sur les Mac équipés d'une puce Apple, l'application se fermait dès qu'on ouvrait un texte. C'est réparé, la lecture s'ouvre normalement, dans le Coin lecture comme dans le Studio.

Sur iPhone et iPad, rien ne change.
```

## 3. Notes pour l'examinateur (1515/4000)

```
bobprompt 2.0.1 corrige un plantage sur Mac (app iPad sur Mac à puce Apple) : en 2.0, ouvrir un texte faisait quitter l'application. Rien d'autre ne change : même interface, même achat intégré.

VÉRIFIER LA CORRECTION (sur Mac, iPhone ou iPad)
1. Sur l'accueil, touchez « Coin lecture », puis l'histoire « Le dragon qui avait peur du noir » : la lecture s'ouvre en plein écran. Le gros bouton jaune Lecture fait tomber les mots un à un sur le nuage.
2. Revenez à l'accueil, touchez « Studio prompteur », puis un exemple : la lecture s'ouvre. En bas, le bouton de style ouvre le choix des styles, le bouton « Aa » ouvre les réglages de lecture.

ACHAT INTÉGRÉ
« bobprompt Premium » (com.bobprompt.premium), non consommable, inchangé : 50 textes au lieu de 2. La page Premium s'ouvre par la couronne en haut de l'accueil ou du Studio, ou en créant un troisième texte. « Restaurer mes achats » est sur cette même page.

COMPTE ET DONNÉES
Aucun compte. Textes, réglages, étoiles et badges restent sur l'appareil. Aucune donnée n'est collectée.

IA FACULTATIVE
« Inventer » utilise Apple Intelligence sur l'appareil (iOS 26, appareils compatibles). En option, l'utilisateur peut saisir sa propre clé OpenAI : seule sa demande est alors envoyée à OpenAI. Sans l'un ni l'autre, l'écran explique comment l'activer ; tout le reste de l'app fonctionne hors ligne.

AUTORISATIONS
Aucune. La voix utilise la synthèse vocale d'iOS ; l'inclinaison (mode 3D) utilise les capteurs de mouvement, qui ne demandent pas d'autorisation.
```

## 4. Examen accéléré (facultatif)

Le plantage touche **chaque** ouverture de texte sur Mac : c'est le cas
prévu par Apple pour demander un examen accéléré, une fois le build envoyé
pour examen. Formulaire : developer.apple.com/contact/app-store/?topic=expedite
(choisir « bobprompt », version 2.0.1). Texte à coller dans le champ
d'explication (en anglais, langue de l'équipe d'examen) :

```
Version 2.0.1 fixes a crash in version 2.0 on Apple silicon Macs (iPad app on Mac): the app quits every time a text is opened, so the app cannot be used on Mac at all. The fix is limited to this crash; nothing else changes.
```

(En français : la 2.0.1 corrige un plantage de la 2.0 sur Mac, à chaque
ouverture de texte ; l'app y est inutilisable ; la correction se limite à ce
plantage.)

## 5. En attendant la sortie (facultatif)

La 2.0 reste en vente sur Mac et plante à chaque texte. Si tu préfères ne
plus la proposer sur Mac d'ici là : App Store Connect › **Tarifs et
disponibilité** › « Apps iPhone et iPad sur Mac à puce Apple » › décocher.
Penser à la recocher une fois la 2.0.1 publiée. Ceux qui l'ont déjà
installée la gardent dans les deux cas.

## 6. Ce qui a été corrigé (pour mémoire)

- Cause : sur Mac, SwiftUI construit le lecteur plein écran avant de lui
  transmettre l'environnement de la fenêtre ; le lecteur ne trouvait pas la
  liste des textes et l'app s'arrêtait (« No Observable object of type
  ScriptStore found »). Les 6 rapports de plantage du 29 novembre 2026
  (2.0, build 8) montrent tous ce message.
- Correction : le lecteur et ses feuilles (réglages, styles, modification)
  reçoivent maintenant explicitement les données de l'app et le profil
  enfants/studio.
- Vérification : nouveau test `PresentationTests` (ouvre un texte en Coin
  lecture et en Studio, et chaque feuille) ; il plantait sur Mac avant la
  correction. Les 36 tests passent sur Mac (« Designed for iPad ») et sur
  simulateur iPhone.

## 7. À vérifier avant d'envoyer

- [ ] Dans Xcode, sur ton Mac : destination « My Mac (Designed for iPad) », ouvrir un texte du Coin lecture et un du Studio, ouvrir les réglages et les styles depuis la lecture : rien ne plante
- [ ] Version 2.0.1 créée dans App Store Connect (« + » à côté de « App iOS »), build 9 envoyé depuis Xcode (Product › Archive)
- [ ] Nouveautés collées, notes pour l'examinateur remplacées
- [ ] « Apps iPhone et iPad sur Mac à puce Apple » coché dans Tarifs et disponibilité
- [ ] Après publication : mettre à jour l'app sur ton Mac depuis l'App Store et ouvrir un texte
- [ ] Rien n'a été créé ni soumis chez Apple par Claude
