# ARA Helper for Studio Pro

[English](README.md) | [日本語](README.ja.md) | [한국어](README.ko.md) | [Bahasa Indonesia](README.id.md) | **Français** | [繁體中文](README.zh-TW.md)

Un ensemble d'outils et de notes pour celles et ceux qui utilisent des plug-ins ARA comme Melodyne ou Synthesizer V dans Fender Studio Pro 8.

- **Lanceur ARA** : crée un raccourci qui démarre Studio Pro sous le nom « Studio One.exe », pour que les plug-ins ARA conçus pour Studio One reconnaissent correctement leur hôte.
- **Script de réglage des fondus** : active automatiquement « Process Volume after Event Effects » quand vous ajoutez Melodyne (ou un autre plug-in de votre choix) en Event FX.
- **Solutions par symptôme** : causes et solutions pour « la jonction entre événements devient plus forte » et « les fins de mots disparaissent » sur les événements qui utilisent Melodyne.

Il ne modifie jamais les fichiers de Studio Pro. Il ne fait qu'ajouter des fichiers, vous pouvez donc toujours revenir en arrière proprement.

> Outil non officiel créé par un particulier. Il n'est affilié ni à Fender, ni à Celemony, ni à Dreamtonics.
> Tout ce qui est écrit ici vient de nos propres tests : utiliser Studio Pro normalement et mesurer l'audio exporté, encore et encore.

Les noms des menus et boutons de Studio Pro sont donnés tels qu'ils s'affichent en anglais.

## Préparation

Deux téléchargements sont proposés dans [Releases](../../releases). Ils sont identiques, sauf pour `ARAHelper.exe`.

| Fichier | Pour qui |
|---|---|
| `ARA_Helper_for_Studio_Pro_1.1.0_exe.zip` | La plupart des gens. Double-cliquez sur `ARAHelper.exe` pour ouvrir la fenêtre |
| `ARA_Helper_for_Studio_Pro_1.1.0.zip` | Si vous préférez ne pas lancer d'exe. La fenêtre s'ouvre depuis le script PowerShell |

1. Téléchargez l'un des deux et extrayez-le où vous voulez.
2. Avant la première utilisation :
   - **Version exe** : `ARAHelper.exe` n'a pas de signature numérique, Windows SmartScreen ou votre antivirus peuvent donc afficher un avertissement. Si « Windows a protégé votre ordinateur » apparaît, appuyez sur « Informations complémentaires » → « Exécuter quand même ». `ARAHelper.exe` ne fait qu'ouvrir `ARAHelperGUI.ps1` du même dossier sans fenêtre de console. Tout le travail est fait par les scripts, lisibles en texte.
   - **Version script** : faites un clic droit sur `ARAHelper.ps1` et `ARAHelperGUI.ps1` → Propriétés → cochez « Débloquer » en bas → OK. Windows peut bloquer par précaution les scripts téléchargés depuis Internet. Cette opération lève ce blocage.

La fenêtre et les messages peuvent s'afficher en English, 日本語, 한국어, Bahasa Indonesia, Français et 繁體中文. Choisissez dans « Language » en haut à droite de la fenêtre. La première fois, elle s'ouvre dans la langue d'affichage de Windows (en English si ce n'est aucune de celles-ci).

## Utiliser la fenêtre

Double-cliquez sur `ARAHelper.exe` (version exe). Avec la version script, faites un clic droit sur `ARAHelperGUI.ps1` et choisissez « Exécuter avec PowerShell ».

1. Vérifiez « Emplacement de Studio Pro ». S'il est vide, utilisez « Parcourir... » pour choisir `Studio Pro.exe`.
2. Cochez les options voulues et appuyez sur « Créer ». Si des droits d'administrateur sont nécessaires, l'outil vous demande s'il faut rouvrir la fenêtre en tant qu'administrateur.
3. Appuyez sur « Lancer » pour démarrer en tant que Studio One.exe. Ensuite, vous pouvez démarrer depuis le raccourci « Studio Pro (ARA Helper) » du bureau.

<p><img src="docs/images/tool-window-en.png" alt="La fenêtre d'ARA Helper" width="280"></p>

**Après une mise à jour de Studio Pro, appuyez de nouveau sur « Créer ».** L'ancien lien est déplacé dans la Corbeille et un nouveau est créé.

**Comment vérifier que c'est bien Studio One.exe qui tourne**
- Dans le Gestionnaire des tâches, ouvrez l'onglet « Détails ». Si la colonne « Nom » indique `Studio One.exe`, c'est bon.
- L'onglet « Processus » et le titre de la fenêtre indiquent toujours « Studio Pro ». C'est normal, car c'est le même fichier.

<p><img src="docs/images/taskmgr-details-ja.png" alt="Studio One.exe dans l'onglet Détails du Gestionnaire des tâches"></p>

Les réglages (`%APPDATA%\Fender\Studio Pro 8`) sont partagés avec votre Studio Pro habituel.

## Dépannage par symptôme

### Quelques mots d'abord

| Mot | Signification |
|---|---|
| Événement | Un bloc audio sur une piste (la partie avec la forme d'onde). |
| Fondu enchaîné | Là où deux événements se chevauchent, le premier son diminue pendant que le suivant augmente, pour une jonction douce. Une ligne en forme de « X » apparaît sur le chevauchement. |
| Touche X | Sélectionnez des événements et appuyez sur X pour poser des fondus enchaînés sur les chevauchements et les jonctions (comme « Create Crossfades » dans le menu). |
| Rendu | Écrit le son édité dans Melodyne, etc. dans un fichier audio normal et remplace l'événement par celui-ci. Se fait avec le bouton de la section Event FX de l'Inspecteur. |

<p><img src="docs/images/crossfade-before-en.png" alt="Deux événements qui se chevauchent simplement (sans fondu)"> <img src="docs/images/crossfade-after-en.png" alt="Après avoir appuyé sur X (fondu sur le chevauchement)"></p>

À gauche : des événements qui se chevauchent simplement. À droite : après les avoir sélectionnés tous les deux et appuyé sur X.

### Symptômes et solutions

**A. Un plug-in ARA n'offre qu'une partie de ses fonctions / ne fonctionne pas dans Studio Pro**
→ Utilisez le [lanceur ARA](#utiliser-la-fenêtre).

**Pour les utilisateurs de Synthesizer V** (vérifié avec Synthesizer V Studio 2 Pro 2.3.1)
- Démarré avec le lanceur, Synthesizer V reconnaît Studio Pro comme « Studio One ». Démarré normalement, il affiche « Unknown ». Vous pouvez le vérifier dans Synthesizer V via Menu → Help → About, dans le champ « Host ».
- En 2.3.1, le mode ARA complet fonctionnait même avec un démarrage normal, et l'audio exporté était exactement le même dans les deux cas. Pour les anciennes versions (2.1–2.2), certains rapportent que le mode complet ne fonctionnait pas avec un démarrage normal. Le lanceur est utile si vous utilisez une ancienne version, ou si de futures versions deviennent plus strictes.
- Les morceaux enregistrés avec Synthesizer V conservaient la voix chantée, quelle que soit la façon dont ils avaient été créés ou ouverts.

<p><img src="docs/images/sv-host-studio-one-ja.png" alt="Champ Host : Studio One"> <img src="docs/images/sv-host-unknown-ja.png" alt="Champ Host : Unknown"></p>

À gauche : démarré avec le lanceur. À droite : démarrage normal. (« ホスト » signifie « Host ».)

**B. Le son devient soudain plus fort ou doublé à la jonction entre événements**
(La hauteur corrigée dans Melodyne peut aussi sembler revenue à l'original.)
- **Cause** : le fondu enchaîné de la jonction a disparu, donc le son précédent et le suivant jouent tous deux jusqu'au bout. Cela arrive après des opérations comme :
  - couper un événement (Alt+X) à l'intérieur d'un chevauchement en fondu enchaîné
  - tirer trop loin une poignée de fondu
  - allonger le bord d'un événement pour qu'il chevauche simplement le suivant
- **Solution** : sélectionnez tous les événements reliés et appuyez sur la **touche X**.
- Vos éditions Melodyne ne sont pas perdues. Après X, le son redevient correct.

<p><img src="docs/images/split-lost-fade-en.png" alt="Juste après une coupe à l'intérieur d'un fondu enchaîné"></p>

Juste après une coupe avec Alt+X à l'intérieur d'un chevauchement en fondu enchaîné. L'événement de droite n'a pas de fondu d'entrée.

**C. Les fins de mots disparaissent ou sont coupées**
En particulier « on l'entendait il y a un instant, mais ça a disparu après le rendu » ou « après avoir mis une autre prise ».
- **Cause** : la fin de l'événement précédent est glissée sous l'événement suivant. Tant que Melodyne est sur l'événement, cette partie joue quand même. Après un rendu, ou en mettant un événement sans Melodyne, elle est masquée par l'événement suivant et ne joue plus.
- **Solution** : sélectionnez les événements qui se chevauchent et appuyez sur la **touche X**. La fin passe désormais en douceur au son suivant.
- Sinon, activer « Play overlaps » dans l'Inspecteur de piste fait aussi jouer la fin. Mais alors chaque chevauchement de cette piste joue les deux sons, ce qui peut doubler le son à d'autres jonctions. La touche X est généralement le meilleur choix.

<p><img src="docs/images/play-overlaps-en.png" alt="Play overlaps dans l'Inspecteur de piste"></p>

**D. Les fondus ou le volume d'événement ne fonctionnent pas bien sur les événements qui utilisent Melodyne**
- **Cause** : le volume d'événement et les fondus sont réglés pour s'appliquer **avant** le traitement de Melodyne.
- **Solution** : sélectionnez l'événement et, dans la section Event FX de l'Inspecteur, mettez l'icône à gauche de « Tail » en orange (activé). Pour l'activer automatiquement chaque fois que vous ajoutez Melodyne, utilisez le [script de réglage des fondus](#script-de-réglage-des-fondus).
- Dans Studio Pro 8.2.2, l'habituel « Edit with Melodyne » (Ctrl+M) l'activait déjà.

<p><img src="docs/images/eventfx-tail-on-en.png" alt="Icône à gauche de Tail en orange (activé)"> <img src="docs/images/eventfx-tail-off-en.png" alt="Icône à gauche de Tail en blanc (désactivé)"></p>

À gauche : activé (orange). À droite : désactivé (blanc).

**E. En streaming, la fenêtre de Studio Pro devient noire / les fenêtres de plug-in ne s'affichent pas**
→ Voir [En cas de capture dans un logiciel de streaming](#en-cas-de-capture-dans-un-logiciel-de-streaming).

**En cas de doute** : après avoir superposé ou coupé des événements qui utilisent Melodyne, sélectionnez tous les événements reliés et appuyez sur X. Cela règle à la fois B et C.

## Script de réglage des fondus

1. Dans la fenêtre, cochez « Installer aussi le script de fondu pour Melodyne », appuyez sur « Créer » et redémarrez Studio Pro.
2. Une nouvelle commande « Audio → Insert Event FX (Volume after FX) » apparaît. Sélectionnez des événements audio et lancez-la : Melodyne est ajouté avec « Process Volume after Event Effects » déjà activé.
3. Pour l'utiliser en macro, chargez `Macros\Melodyne (Volume after FX).studioonemacro` comme décrit dans « Charger une macro » ci-dessous. Attribuez-lui un raccourci clavier et utilisez-la à la place de l'habituel « Edit with Melodyne ».

### Charger une macro

1. Ouvrez « Studio Pro → Macro Organizer » dans le menu de Studio Pro.
2. Appuyez sur « Show Macros Folder in Explorer/Finder » en bas, puis copiez le fichier de macro voulu (`.studioonemacro`) dans le dossier qui s'ouvre.
3. Appuyez sur « Refresh » dans le Macro Organizer : la macro apparaît dans la liste.
4. Dans « Studio Pro → Keyboard Shortcuts... », sélectionnez la macro sous « Macros », saisissez une touche et appuyez sur « Assign ». Sélectionnez des événements et appuyez sur cette touche pour la lancer.

<p><img src="docs/images/macro-organizer-en.png" alt="Macro Organizer" width="420"></p>

Le Macro Organizer de Studio Pro 8.2.2 n'a pas de bouton « Import » ; le chargement a fonctionné de cette façon.

### L'utiliser avec d'autres plug-ins que Melodyne

Vous pouvez créer le même type de macro pour Synthesizer V ou tout autre plug-in.

1. Ajoutez comme d'habitude le plug-in à automatiser en Event FX, puis enregistrez le morceau (inutile d'enregistrer ou d'éditer quoi que ce soit).
2. Appuyez sur « Créer des macros pour d'autres plug-ins... » et choisissez ce morceau (`.song`).
3. Pour chaque Event FX du morceau, une macro nommée « nom du plug-in (Volume after FX) » est créée dans le dossier `Macros`. Le dossier s'ouvre automatiquement.
4. Chargez la macro voulue comme décrit dans « Charger une macro » ci-dessus.

- Le morceau est seulement lu, jamais modifié.
- Si une macro du même nom existe déjà, elle est laissée telle quelle.

### Bon à savoir

- Dans Studio Pro 8.2.2, l'« Edit with Melodyne » (Ctrl+M) standard activait déjà ce réglage. La commande est utile quand vous ajoutez des plug-ins par d'autres moyens qui le laissent désactivé, et pour les morceaux créés avec d'anciennes versions.
- Dans la section Event FX de l'Inspecteur, l'icône à gauche de « Tail » correspond à ce réglage (orange = activé, blanc = désactivé).
- Pour les événements qui ont déjà Melodyne, sélectionnez l'événement et cochez à la main « Process Volume after Event Effects » dans l'Inspecteur (le script ne l'active qu'à l'ajout d'un plug-in).
- **Ce script ne règle pas les symptômes B et C.** Réglez-les avec la touche X.

## En cas de capture dans un logiciel de streaming

La capture de fenêtre des logiciels de streaming mémorise souvent la fenêtre avec le nom de son exe. Démarré depuis le lanceur, le nom de l'exe devient `Studio One.exe` : une source existante peut ne plus trouver Studio Pro et **votre stream peut afficher un écran noir**.

- Ouvrez les réglages de la source et choisissez de nouveau la fenêtre, celle marquée `[Studio One.exe]`.
- Si vous alternez entre démarrage normal et lanceur, garder deux sources est l'option sûre.
- La capture d'écran (le moniteur entier) n'est pas concernée.

Si les spectateurs ne voient pas une fenêtre de plug-in, vérifiez aussi ceci :
- Un plug-in ouvert dans une fenêtre séparée n'apparaît pas dans la capture de fenêtre. Ouvrez-le dans Studio Pro, ou utilisez la capture d'écran.
- S'il est noir ou vide même dans Studio Pro, passez à une méthode de capture plus récente, comme « Windows 10 (1903 et ultérieur) ».

## Désinstallation

Appuyez sur « Désinstaller... » dans la fenêtre. La confirmation propose « Non » par défaut. Seul ce que l'outil a créé est déplacé **dans la Corbeille** :

- `Studio One.exe` (le lien physique) dans le dossier de Studio Pro
- les raccourcis du bureau et du menu Démarrer (y compris ceux portant des noms de versions précédentes)
- le script de réglage des fondus (`Scripts\cbapps.volumeafterfx.package` dans le dossier de Studio Pro)
- la langue choisie dans la fenêtre (`%APPDATA%\CBApps\ARA Helper for Studio Pro`)

Il a existé un jeu dont le désinstalleur effaçait des dossiers sans rapport. Pour que rien de tel ne puisse arriver, cet outil vérifie un à un, par leur nom, les fichiers qu'il a créés, et ne fait que les déplacer dans la Corbeille. Rien n'est supprimé définitivement, une erreur peut donc être annulée. Studio Pro et ses réglages restent tels quels.

**Supprimez les macros chargées depuis Studio Pro.** Cet outil ne supprime pas les macros que vous avez copiées dans le dossier des macros. Ouvrez le Macro Organizer de Studio Pro, sélectionnez les macros « ... (Volume after FX) » et appuyez sur « Delete ». Si vous avez attribué un raccourci clavier, retirez-le d'abord : dans « Studio Pro → Keyboard Shortcuts... », sélectionnez la macro sous « Macros », sélectionnez la touche et appuyez sur « Remove ». Dans nos tests, « Delete » supprimait le fichier du dossier des macros, mais le raccourci restait et revenait quand nous rechargions la même macro.

Enfin, déplacez vous-même le dossier extrait (`ARA_Helper_for_Studio_Pro`) dans la Corbeille. Les fichiers de macro créés par l'outil sont dedans, ils partent donc aussi.

## Configuration requise

- Windows 11 / Windows PowerShell 5.1
- Fender Studio Pro 8.2.2 (le dossier de Studio Pro doit être sur un disque NTFS)
- Plug-ins testés : Melodyne 5, Synthesizer V Studio 2 Pro 2.3.1

## Autres notes

- **Données** : cet outil ne collecte aucune donnée et ne se connecte pas à Internet. La seule chose qu'il enregistre est la langue choisie dans la fenêtre.
- **Mises à jour** : il n'y a ni vérification ni mise à jour automatique, et ce n'est pas prévu. Téléchargez vous-même les nouvelles versions depuis [Releases](../../releases).

## Licence et crédits

- [MIT License](LICENSE)
- Développeur : ChromeBread feat. BlackDream
- Fender, Studio Pro et Studio One sont des marques ou des marques déposées de Fender Musical Instruments Corporation. Melodyne est une marque de Celemony Software GmbH. Synthesizer V est une marque de Dreamtonics Co., Ltd.

---

## En détail (pour les développeurs)

La suite s'adresse à ceux qui veulent plus de détails, ou qui créent des scripts et des outils pour Studio Pro. Tout a été confirmé en utilisant Studio Pro normalement et en mesurant l'audio exporté.

### Fichiers

| Fichier | Rôle |
|---|---|
| `ARAHelper.ps1` | Script principal (ligne de commande). Lien physique, raccourcis, installation du script, macros et désinstallation |
| `ARAHelperGUI.ps1` | La fenêtre. Appelle `ARAHelper.ps1` dans le même processus |
| `ARAHelper.exe` | Seulement dans la version exe. Ouvre `ARAHelperGUI.ps1` sans fenêtre de console. Source : `launcher\Launcher.cs` |
| `lang\` | Textes de chaque langue. `en.psd1` sert de base ; un élément absent d'une autre langue s'affiche en anglais |
| `FadeFix\` | Contenu du script de réglage des fondus. Zippé à l'installation et placé dans le dossier `Scripts` de Studio Pro |
| `Macros\` | Macros utilisateur qui appellent la commande ci-dessus (une pour Melodyne est incluse ; celles pour d'autres plug-ins sont créées ici par « créer des macros pour d'autres plug-ins ») |
| `tools\` | Scripts de test (création de signaux de test, mesure du niveau, mesure de la hauteur). Non inclus dans le zip de la version |
| `docs\images\` | Captures d'écran de ce README |
| `build.ps1` | Crée les zip de la version. Non inclus dans le zip |

### Ligne de commande

```powershell
powershell -ExecutionPolicy Bypass -File .\ARAHelper.ps1 [options]
```

| Option | Effet |
|---|---|
| (aucune) | Trouve Studio Pro automatiquement et crée le lien physique et un raccourci sur le bureau |
| `-Path "D:\Apps\Studio Pro 8"` | Indique l'emplacement (un dossier ou l'exe) |
| `-StartMenu` | Crée aussi un raccourci dans le menu Démarrer |
| `-InstallFadeFix` | Place le script de réglage des fondus dans le dossier `Scripts` |
| `-MacroFromSong "song.song"` | Crée une macro pour chaque Event FX du morceau dans le dossier `Macros` (ne nécessite ni l'emplacement de Studio Pro ni les droits d'administrateur) |
| `-NoLaunch` | Ne demande pas « lancer maintenant ? » à la fin |
| `-Language ja` | Langue des messages (`en` / `ja` / `ko` / `id` / `fr` / `zh-TW`). Par défaut : la langue choisie dans la fenêtre, puis la langue d'affichage de Windows |
| `-Uninstall` | Déplace ce qu'il a créé (lien physique, raccourcis, script de réglage des fondus, réglage de langue) dans la Corbeille |

- Il cherche dans `C:\Program Files\Fender\Studio Pro 8\` et `C:\Program Files\Fender\Studio Pro\`. S'il ne trouve rien, il demande le dossier.
- Écrire dans Program Files nécessite des droits d'administrateur. S'ils manquent, une confirmation apparaît.

### Créer le script de réglage des fondus à la main (à copier-coller)

Vous pouvez créer vous-même le même script et la même macro, sans l'outil. Tout leur contenu est ici.

1. Créez un dossier nommé `FadeFix` où vous voulez et enregistrez-y ces trois fichiers (en UTF-8).

   `FadeFix\VolumeAfterFx.js`
   ```js
   // Inserts an Event FX with "Process Volume after Event Effects" already ON (fadesAfterFx = true),
   // so event volume and fades are applied after Melodyne instead of before it.
   // Macro arguments: cid (plug-in class ID, default Melodyne), tail (seconds, default 0).

   // Celemony's fixed VST3 class ID for Melodyne (same on every PC)
   var kMelodyneCID = "{5653544D-6C70-676D-656C-6F64796E6520}";

   function VolumeAfterFxTask ()
   {
   	this.interfaces = [Host.Interfaces.IEditTask, Host.Interfaces.IPersistAttributes];
   	this.cid = kMelodyneCID;
   	this.tail = 0;

   	// IPersistAttributes (macro arguments)
   	this.storeValues = function (attributes)
   	{
   		attributes.setAttribute ("cid", this.cid);
   		attributes.setAttribute ("tail", this.tail);
   		return Host.Results.kResultOk;
   	}

   	this.restoreValues = function (attributes)
   	{
   		if(attributes.contains ("cid") && String (attributes.getAttribute ("cid")) != "")
   			this.cid = String (attributes.getAttribute ("cid"));
   		if(attributes.contains ("tail"))
   			this.tail = Number (attributes.getAttribute ("tail")) || 0;
   		return Host.Results.kResultOk;
   	}

   	// IEditTask
   	this.prepareEdit = function (context)
   	{
   		return Host.Results.kResultOk;
   	}

   	this.performEdit = function (context)
   	{
   		var fx = context.functions.root.createFunctions ("AudioEffectFunctions");
   		var iterator = context.iterator;
   		if(!fx || !iterator)
   			return Host.Results.kResultFailed;

   		var firstSlot = null;
   		while(!iterator.done ())
   		{
   			var audioEvent = iterator.next ();
   			var slot = fx.insertEventEffect (audioEvent, this.cid, true);
   			if(this.tail != 0)
   				fx.setEventEffectTail (audioEvent, this.tail);
   			if(!firstSlot)
   				firstSlot = slot;
   		}
   		if(firstSlot)
   			firstSlot.openEditor ();
   		return Host.Results.kResultOk;
   	}
   }

   function createInstance ()
   {
   	return new VolumeAfterFxTask;
   }
   ```

   `FadeFix\classfactory.xml`
   ```xml
   <?xml version="1.0" encoding="UTF-8"?>
   <ClassFactory>
   	<Version name="Volume after FX" version="1.0.0" vendor="CBApps"/>

   	<!-- Shows up as command "Audio | Insert Event FX (Volume after FX)" (keyboard shortcuts and macros) -->
   	<ScriptClass
   		classID="{6C1E2B7A-3F4D-4E8B-9A51-2D7C0F8E4B93}"
   		category="EditTask"
   		subCategory="AudioEdit"
   		name="Insert Event FX (Volume after FX)"
   		sourceFile="VolumeAfterFx.js"
   		functionName="createInstance">
   		<Attribute id="menuGroup" value="AudioProcess"/>
   		<Attribute id="arguments" value="..."/>
   	</ScriptClass>
   </ClassFactory>
   ```

   `FadeFix\metainfo.xml`
   ```xml
   <?xml version="1.0" encoding="UTF-8"?>
   <MetaInformation>
   	<Attribute id="Package:ID" value="cbapps.studiopro.volumeafterfx"/>
   	<Attribute id="Package:Name" value="Insert Event FX (Volume after FX)"/>
   	<Attribute id="Package:Version" value="1.0.0"/>
   </MetaInformation>
   ```

2. Sélectionnez **les trois fichiers à l'intérieur** de `FadeFix` (pas le dossier lui-même), clic droit → « Compresser vers » → « Fichier ZIP », puis renommez le zip en `cbapps.volumeafterfx.package`.
3. Fermez Studio Pro et copiez le paquet dans le dossier `Scripts` du dossier de Studio Pro (en général `C:\Program Files\Fender\Studio Pro 8\Scripts`). Si Windows demande l'autorisation d'administrateur, appuyez sur « Continuer ».
4. Démarrez Studio Pro. La commande « Audio → Insert Event FX (Volume after FX) » apparaît.
5. Pour la macro, enregistrez le contenu suivant sous `Melodyne (Volume after FX).studioonemacro` et chargez-la comme décrit dans [Charger une macro](#charger-une-macro).

   `Melodyne (Volume after FX).studioonemacro`
   ```xml
   <?xml version="1.0" encoding="UTF-8"?>
   <Macro title="Melodyne (Volume after FX)" group="Event FX" description="Insert Melodyne as Event FX with Process Volume after Event Effects ON">
   	<CommandElement category="Audio" name="Insert Event FX (Volume after FX)">
   		<CommandArgument name="cid" value="{5653544D-6C70-676D-656C-6F64796E6520}"/>
   		<CommandArgument name="tail" value="0"/>
   	</CommandElement>
   </Macro>
   ```

Pour un autre plug-in, remplacez la valeur de `cid` par l'ID de classe de ce plug-in, ainsi que le nom dans `title`. Pour trouver l'ID de classe, ajoutez le plug-in en Event FX, enregistrez le morceau, copiez le fichier `.song` et renommez la copie en `.zip` (un morceau est un zip). À l'intérieur, `Song\mediapool.xml` l'indique sous la forme `classID="{...}"`. `tail` est la traîne de l'Event FX en secondes ; 0 la laisse inchangée.

### Fonctionnement du lanceur ARA

- Dans nos tests, certains plug-ins ARA reconnaissaient l'hôte différemment selon le nom de l'exe utilisé pour démarrer Studio Pro. Avec Synthesizer V Studio 2 Pro 2.3.1, le champ « Host » de About affichait « Unknown » avec `Studio Pro.exe`, et « Studio One » avec `Studio One.exe`.
- Le lanceur crée donc dans le dossier de Studio Pro un lien physique NTFS nommé `Studio One.exe` et le démarre. C'est le même fichier, il n'utilise donc pas d'espace disque supplémentaire.
- Un lien physique pointe vers le fichier tel qu'il était à la création du lien. Après une mise à jour de Studio Pro, il pointe toujours vers l'ancien fichier et doit être recréé. Le lanceur vérifie avec `fsutil hardlink list` s'il s'agit du même fichier ; sinon, il déplace l'ancien lien dans la Corbeille et en crée un nouveau.
- Le dossier des réglages est partagé quel que soit le nom de l'exe. Seul le nom du fichier journal change : `Studio One.log` au lieu de `Studio Pro.log`.

Avec Synthesizer V, nous avons vérifié ainsi :
1. Ajouter le plug-in ARA de Synthesizer V en Event FX à un événement contenant un son de test 1 kHz faible (`quiet_1k.wav`)
2. Choisir une voix et placer des notes dans le piano roll
3. Exporter, et voir si c'est toujours 1 kHz (passé tel quel) ou remplacé par du chant (le niveau monte d'environ -43 dB à environ -23 dB, avec des harmoniques aux hauteurs des notes)
4. Enregistrer, rouvrir, ouvrir aussi sous l'autre nom d'exe, et comparer les exports (tous identiques)

### Pourquoi les symptômes B et C se produisent

Les faits issus des tests et les hypothèses qu'on en tire sont séparés.

**Faits (confirmés avec Studio Pro 8.2.2 et Melodyne 5)**

1. Quand des événements se chevauchent sur une même piste, les événements normaux ne jouent **que l'événement du dessus (le plus tardif)**. La partie recouverte ne joue pas.
2. Un événement avec ARA (Melodyne) en Event FX **joue quand même lorsqu'il est recouvert**. Sans fondu enchaîné, les deux sons s'additionnent dans le chevauchement.
3. Que la partie recouverte joue ou non dépend **uniquement du fait que l'événement recouvert (le précédent) a ARA**. L'événement du dessus n'a aucune influence.

   | Événement du dessous (précédent) | Événement du dessus (tardif) | Son recouvert |
   |---|---|---|
   | aucun | aucun | silencieux |
   | aucun | Melodyne | silencieux |
   | Melodyne | aucun | joue |
   | Melodyne | Melodyne | joue |
   | Melodyne → rendu | aucun | silencieux |
   | Pro EQ (Event FX non ARA) | aucun | silencieux |

   Avec « Play overlaps » activé sur la piste, la partie recouverte joue même sans ARA (vérifié avec un événement rendu).

4. Couper à l'intérieur d'un chevauchement en fondu enchaîné ne laisse aucun fondu d'entrée sur le nouvel événement de droite. Cela arrive avec ou sans ARA, mais avec des événements normaux seul celui du dessus joue (fait 1), donc personne ne le remarque. Avec des événements ARA, les deux jouent (fait 2), donc le son double.
5. Deux événements issus du même enregistrement, superposés exactement et jouant tous les deux, additionnent la même forme d'onde et deviennent environ +6 dB plus forts (mesuré +5 à 6 dB).
6. L'export hors ligne et la lecture en direct enregistrée via loopback concordaient dans toutes les conditions.
7. Activer ou désactiver « Process Volume after Event Effects » ne changeait pas les faits 1–5.
8. Les faits 1–5 ont été vérifiés avec des sons de test.

**Hypothèse (nous n'avons pas examiné le fonctionnement interne)**

ARA est généralement décrit comme un système où le plug-in lit lui-même le fichier audio d'origine et produit seul le son de sa région. Cela expliquerait pourquoi le « ne pas jouer la partie recouverte » de Studio Pro n'a aucun effet sur la sortie du plug-in. Le Pro EQ non ARA, lui, était bien masqué (tableau du fait 3) : nous avons donc au moins confirmé que c'est propre à ARA.

**Comment cela mène aux symptômes**

- Symptôme B (doublement) : les faits 2, 4 et 5 ensemble.
- Symptôme C (fins qui disparaissent) : les faits 1 et 3. Une fin qui jouait tant que Melodyne était là est masquée dès qu'ARA est retiré, par exemple par un rendu.

**Pour les créateurs d'outils** : un script qui trouve les événements Melodyne qui se chevauchent sans fondu enchaîné, ou qui leur en ajoute, serait utile (ce dépôt n'en a pas encore). Notez que les chevauchements se comportent différemment : « les deux jouent » pour les événements ARA, « seul celui du dessus joue » pour les événements normaux.

### Comment tester

**1. Créer les sons de test** (Python 3)

```powershell
python tools\make_test_tones.py <output folder>
```

| Fichier | Contenu | Usage |
|---|---|---|
| `step_tone.wav` | Un son qui change de hauteur toutes les 0,5 s (8 s, -14 dBFS constant) | Observer les changements de niveau. Melodyne détecte des notes séparées |
| `sustain_tone.wav` | Un la 3 (A3) tenu 3 s | Raccourcir ou allonger une fin de mot |
| `quiet_1k.wav` | Un son 1 kHz faible (-43 dBFS) | Superposer comme enregistrement différent. On voit tout de suite si le son recouvert joue (environ -14 dB) ou est masqué (environ -43 à -46 dB) |

**2. Préparer les conditions dans Studio Pro**

À un tempo de 120 en 4/4, une mesure = 2 secondes. Le symptôme C, par exemple, se reproduit ainsi :

1. Placer `step_tone.wav`, couper à la mesure 3 et supprimer le reste (0–4 s)
2. Placer `quiet_1k.wav` sur la même piste à la mesure 2.3 (3 s) pour que 3–4 s se chevauchent
3. Exporter chaque condition et comparer : sans Melodyne / Melodyne sur le précédent seulement / sur le suivant seulement / sur les deux / après rendu du précédent / X après rendu

**3. Exporter et mesurer**

```powershell
python tools\levels.py mixdown.wav                # level per 20 ms; shows spans more than 1.5 dB off the median
python tools\pitch.py step_tone.wav mixdown.wav   # semitones off the source every 0.1 s (needs numpy)
```

**4. Enregistrer aussi la lecture en direct**

L'export est un traitement hors ligne et peut différer de la lecture en direct. Enregistrez l'entrée loopback de votre interface audio et comparez. Si vous jouez via ASIO, Windows (loopback WASAPI) ne peut pas l'enregistrer.

```powershell
# Example: record the loopback input for 11 s (start recording, then play in Studio Pro)
ffmpeg -f dshow -i "audio=<name of your loopback input>" -t 11 -ac 1 -ar 48000 live.wav
```

**Pièges**

- **Des éditions de volume seules ne permettent pas de distinguer les cas** : si vous testez en baissant une note de 6 dB dans Melodyne, « l'édition est perdue et le niveau est revenu à l'original » et « le même son a doublé (+6 dB) » donnent le même chiffre. **Déplacez plutôt la hauteur**.
- **Ayez un point de comparaison** : faites la même chose sur des événements sans Melodyne. Vous verrez la différence entre les faits 1 et 2.
- **Séparez les cas même enregistrement / enregistrements différents** : le même enregistrement s'aligne et donne +6 dB ; des enregistrements différents, non.
- **Comparez les exports entre eux, pas avec le fichier source** : quand vous importez un fichier audio, Studio Pro peut étirer légèrement l'événement pour l'adapter au tempo du fichier (le fichier essayé est passé de 4,34 s à environ 4,5 s). Comparez des exports du même morceau en ne changeant que la condition.
- **Le dossier d'export dépend du morceau** : un nouveau morceau exporte dans son propre dossier `Mixdown`.
- **Les raccourcis ne marchent pas quand un IME japonais est actif** : désactivez l'IME pour tester au clavier.

### Créer la version

```powershell
powershell -ExecutionPolicy Bypass -File .\build.ps1 1.1.0
```

- Crée `ARA_Helper_for_Studio_Pro_1.1.0.zip` (scripts seulement) et `ARA_Helper_for_Studio_Pro_1.1.0_exe.zip` (avec `ARAHelper.exe`) dans `dist\1.1.0\`. Si ce dossier existe déjà, il s'arrête pour qu'aucun ancien fichier ne s'y glisse. Déplacez-le d'abord.
- `ARAHelper.exe` est compilé à partir de `launcher\Launcher.cs` avec le compilateur C# fourni avec Windows (.NET Framework 4). Rien à installer.
- Il s'arrête si la version dans l'en-tête de `ARAHelper.ps1` et `ARAHelperGUI.ps1`, ou la version de fichier de l'exe, n'est pas celle indiquée.
- Enregistrez les fichiers `.ps1` et `lang\*.psd1` en UTF-8 avec BOM. Windows PowerShell 5.1 lit mal le texte non anglais sans BOM.
- Le `.package` du script de fondu est créé à l'installation en zippant le dossier `FadeFix`. Il n'est pas inclus dans la version.
