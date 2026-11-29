# bobprompt — mise à jour 2.0.1 (à saisir dans App Store Connect)

Version **2.0.1**, build **10** · identifiant du bundle `com.bobprompt.app`.

> **Le build 9 ne suffit pas.** Il corrige le plantage à l'ouverture d'un
> texte, mais pas la voix muette (section 6). C'est le **build 10** qui doit
> partir avec la version 2.0.1 : voir « Remplacer le build 9 » ci-dessous.

## Remplacer le build 9 par le build 10

1. Xcode › Product › Archive, puis « Distribute App » › App Store Connect :
   le build 10 arrive dans App Store Connect (traitement de quelques
   minutes à une heure, un courriel d'Apple le signale).
2. Si la version 2.0.1 est **« En attente d'examen »** ou **« En cours
   d'examen »** avec le build 9 : page de la version 2.0.1 › **« Retirer
   de l'examen »** (elle repasse en préparation, rien n'est perdu).
3. Section « Build » de la version 2.0.1 : retirer le build 9 (icône moins
   au survol), « + », choisir le **build 10**.
4. Vérifier les Nouveautés et les notes pour l'examinateur (sections 2 et
   3 : elles parlent maintenant aussi de la voix), puis « Soumettre pour
   examen ».
5. Si la 2.0.1 n'a pas encore été soumise : étapes 1, 3 et 4 seulement.
6. Si la 2.0.1 est déjà **acceptée** (« En attente de publication par le
   développeur ») : « Rejeter cette version » sur sa page, puis étapes 3
   et 4. Si elle est déjà **en vente** avec le build 9 : il faudra une
   version 2.0.2 avec ces corrections ; dis-le-moi et je la prépare.

Correctifs, surtout pour le Mac (l'app iPad installée depuis l'App Store sur
un Mac à puce Apple) : la 2.0 se fermait dès qu'on ouvrait un texte ; et,
voix activée, le texte filait jusqu'au bout en quelques secondes quand la
voix choisie restait muette. Interface inchangée.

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

## 2. Nouveautés (608/4000)

```
CORRECTIONS POUR MAC
• Sur les Mac équipés d'une puce Apple, l'application se fermait dès qu'on ouvrait un texte. C'est réparé, dans le Coin lecture comme dans le Studio.
• Voix activée, le texte pouvait défiler d'un coup jusqu'à la fin quand la voix choisie restait muette (c'est le cas de certaines voix téléchargées dans macOS). bobprompt passe maintenant à une autre voix française, et le texte avance au rythme de la voix, mot à mot.

SUR IPHONE ET IPAD
• Le réglage de voix « Automatique » préfère maintenant Thomas ou Amélie aux voix Eloquence (Eddy, Flo…) quand aucune voix améliorée n'est installée.
```

## 3. Notes pour l'examinateur (1736/4000)

```
bobprompt 2.0.1 corrige deux problèmes vus sur Mac (app iPad sur Mac à puce Apple) : en 2.0, ouvrir un texte faisait quitter l'application ; et, voix activée, une voix restée muette faisait défiler tout le texte en quelques secondes. Même interface, même achat intégré.

VÉRIFIER LES CORRECTIONS (sur Mac, iPhone ou iPad)
1. Sur l'accueil, touchez « Coin lecture », puis l'histoire « Le dragon qui avait peur du noir » : la lecture s'ouvre en plein écran. Le gros bouton jaune Lecture fait tomber les mots un à un sur le nuage.
2. Revenez à l'accueil, touchez « Studio prompteur », puis un exemple : la lecture s'ouvre. En bas, le bouton de style ouvre le choix des styles, le bouton « Aa » ouvre les réglages de lecture.
3. Dans ces réglages, activez « Lire à voix haute », fermez avec OK, puis lancez la lecture : le texte avance au rythme de la voix, mot à mot.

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
Version 2.0.1 fixes a crash in version 2.0 on Apple silicon Macs (iPad app on Mac): the app quits every time a text is opened, so the app cannot be used on Mac at all. The update fixes this crash and a related Mac issue where read-aloud mode skipped to the end of the text when the selected voice stayed silent. No other changes.
```

(En français : la 2.0.1 corrige un plantage de la 2.0 sur Mac, à chaque
ouverture de texte, qui rend l'app inutilisable sur Mac ; elle corrige aussi
la lecture à voix haute qui filait au bout du texte quand la voix restait
muette. Rien d'autre ne change.)

## 5. En attendant la sortie (facultatif)

La 2.0 reste en vente sur Mac et plante à chaque texte. Si tu préfères ne
plus la proposer sur Mac d'ici là : App Store Connect › **Tarifs et
disponibilité** › « Apps iPhone et iPad sur Mac à puce Apple » › décocher.
Penser à la recocher une fois la 2.0.1 publiée. Ceux qui l'ont déjà
installée la gardent dans les deux cas.

## 6. Ce qui a été corrigé (pour mémoire)

### Plantage à l'ouverture d'un texte (Mac)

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
  correction.

### Voix muette : le texte filait au bout (Mac)

- Constat (capture du 29 novembre 2026) : Studio, voix activée,
  « Automatique », 18 mots/min ; 70 mots « lus » en 3 s (1301 mots/min).
- Cause : « Automatique » prend la meilleure voix française, ici
  « Thomas (premium) », voix améliorée téléchargée dans macOS. Dans l'app
  iPad sur Mac, elle démarre puis « termine » en 0,1 à 0,2 s sans rien
  prononcer. Le lecteur, guidé par la voix, croyait la lecture finie et
  filait au bout. Les 18 autres voix françaises du Mac (Thomas standard,
  Amélie, Eddy, Flo…) parlent normalement.
- Correction (`SpeechEngine`) : une voix qui « finit » sans avoir prononcé un
  mot est écartée pour la session ; la même lecture reprend aussitôt avec la
  meilleure voix suivante, sur une synthèse neuve (l'ancienne, arrêtée en
  plein traitement de la voix muette, annulait aussi la reprise). Si aucune
  voix ne parle, le texte défile à la vitesse choisie. Même parade pour
  « Écouter cette voix » et le mot touché du Coin lecture.
- Réglages : une voix repérée muette porte la mention « muette ici », un
  message le signale après l'essai ; sur Mac, l'aide sous la section Voix
  l'explique (au lieu de renvoyer aux réglages de l'iPhone).
- « Automatique » : à qualité égale, Thomas ou Amélie avant les voix
  Eloquence (Eddy, Flo…). Sur iPhone sans voix améliorée, c'était Eddy.
- Vérification : nouveau test `VoiceTests` (voix activée, 18 mots/min : le
  texte n'est pas au bout après 2 s) ; il échouait sur Mac avant la
  correction. Trace sur Mac : voix muette écartée en 0,07 s, Thomas
  standard reprend à 0,29 s, puis mot à mot jusqu'au bout.

Les 37 tests passent sur Mac (« Designed for iPad ») et sur simulateur
iPhone.

## 7. À vérifier avant d'envoyer

- [ ] Dans Xcode, sur ton Mac : destination « My Mac (Designed for iPad) », ouvrir un texte du Coin lecture et un du Studio, ouvrir les réglages et les styles depuis la lecture : rien ne plante
- [ ] Toujours sur le Mac : Studio, « Aa » › Voix › « Automatique », « Écouter cette voix » (une voix parle), puis lecture voix activée à 18 mots/min : le texte suit la voix, sans filer au bout
- [ ] Version 2.0.1 créée dans App Store Connect (« + » à côté de « App iOS »), **build 10** choisi dans la version (le build 9 retiré)
- [ ] Nouveautés collées, notes pour l'examinateur remplacées
- [ ] « Apps iPhone et iPad sur Mac à puce Apple » coché dans Tarifs et disponibilité
- [ ] Après publication : mettre à jour l'app sur ton Mac depuis l'App Store et ouvrir un texte
- [ ] Rien n'a été créé ni soumis chez Apple par Claude
