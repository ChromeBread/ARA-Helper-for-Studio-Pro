# ARA Helper for Studio Pro

[English](README.md) | **日本語** | [한국어](README.ko.md) | [Bahasa Indonesia](README.id.md) | [Français](README.fr.md) | [繁體中文](README.zh-TW.md)

Fender Studio Pro 8 で、Melodyne や Synthesizer V などの ARA プラグインを使うときの困りごとを助ける、ツールと解説のセットです。

- **ARA ランチャー**：Studio Pro を「Studio One.exe」という名前で起動するショートカットを作ります。Studio One 向けに作られた ARA プラグインが、つなぎ先を正しく認識できるようになります。
- **フェード設定スクリプト**：Melodyne などをイベント FX に入れるときに、「Process Volume after Event Effects」を自動でオンにします。使うプラグインは自分で選べます。
- **症状別の直し方**：Melodyne を入れたイベントで「つなぎ目の音が大きくなる」「語尾が消える」ときの、原因と直し方です。

Studio Pro 本体のファイルは書き換えません。ファイルを足すだけなので、いつでもきれいに元へ戻せます。

> このソフトは個人が作った非公式のツールです。Fender、Celemony、Dreamtonics とは関係ありません。
> ここに書いたことは、すべて私たちが Studio Pro を普通に使い、書き出した音を測るテストを重ねて確かめた結果です。

## 準備

[Releases](../../releases) には2つの zip があります。中身は `ARAHelper.exe` があるかどうかだけが違います。

| ファイル | 向いている人 |
|---|---|
| `ARA_Helper_for_Studio_Pro_1.1.0_exe.zip` | ふつうはこちら。`ARAHelper.exe` をダブルクリックすると画面が開きます |
| `ARA_Helper_for_Studio_Pro_1.1.0.zip` | exe を動かしたくない方。PowerShell のスクリプトから画面を開きます |

1. どちらかをダウンロードして、好きな場所に展開します。
2. 初めて使う前に：
   - **exe 同梱版**：`ARAHelper.exe` には電子署名が無いので、Windows の SmartScreen やウイルス対策ソフトが警告を出すことがあります。「WindowsによってPCが保護されました」と出たら、「詳細情報」→「実行」を押してください。`ARAHelper.exe` は、同じフォルダの `ARAHelperGUI.ps1` をコンソールの窓を出さずに開くだけです。処理はすべてスクリプトが行い、その中身は文字で読めます。
   - **スクリプト版**：`ARAHelper.ps1` と `ARAHelperGUI.ps1` を右クリック →「プロパティ」→ 下のほうの「許可する」にチェック →「OK」。インターネットから取ってきたスクリプトは、Windows が念のため止めることがあります。これはその止めを外す操作です。

画面とメッセージは、English・日本語・한국어・Bahasa Indonesia・Français・繁體中文で表示できます。画面の右上の「Language」で選んでください。初めて開いたときは、Windows の表示言語で開きます（どれにも当たらないときは English）。

## 使い方（画面で操作する）

`ARAHelper.exe` をダブルクリックします（exe 同梱版）。スクリプト版では、`ARAHelperGUI.ps1` を右クリックして「PowerShell で実行」を選びます。

1. 「Studio Pro の場所」を確かめます。自動で入らないときは「参照...」で `Studio Pro.exe` を選びます。
2. 必要なオプションにチェックを入れて「作成」を押します。管理者権限が必要なときは、画面を管理者として開き直すか聞かれます。
3. 「起動」で、Studio One.exe として起動します。次からは、デスクトップの「Studio Pro (ARA Helper)」から起動できます。

<p><img src="docs/images/tool-window-ja.png" alt="ARA Helper の画面" width="280"></p>

**Studio Pro を更新したら、もう一度「作成」を押してください。** 古いものをごみ箱へ移して、作り直します。

**Studio One.exe として起動できているかの確かめ方**
- タスクマネージャーの「詳細」タブで、「名前」の列が `Studio One.exe` になっていれば大丈夫です。
- 「プロセス」タブやウィンドウの題名には「Studio Pro」と出ます。中身は同じファイルなので、これで正常です。

<p><img src="docs/images/taskmgr-details-ja.png" alt="タスクマネージャーの「詳細」タブに出た Studio One.exe"></p>

設定（`%APPDATA%\Fender\Studio Pro 8`）は、普段の Studio Pro と共有されます。

## 困ったときは：症状から探す

### 先に知っておくと分かりやすい言葉

| 言葉 | 意味 |
|---|---|
| イベント | トラックに並んでいる、音の四角いかたまり（波形が描かれた部分）です。 |
| クロスフェード | 2つのイベントが重なっているところで、前の音を小さくしながら次の音を大きくして、なめらかにつなぐことです。重なりに「×」のような線が出ます。 |
| X キー | イベントを選んで押すと、重なりやつなぎ目にクロスフェードを付けます（メニューの「クロスフェードを作成」と同じです）。 |
| レンダー | Melodyne などで直した音を、ふつうの音声ファイルとして書き出して置き換えることです。インスペクターの「イベントFX」欄のボタンで行います。 |

<p><img src="docs/images/crossfade-before-ja.png" alt="重ねただけの2つのイベント（クロスフェードなし）"> <img src="docs/images/crossfade-after-ja.png" alt="X キーを押したあと（重なりにクロスフェード）"></p>

左：イベントを重ねただけ　右：2つを選んで X キーを押したあと

### 症状と直し方

**A. ARA プラグインが一部の機能しか使えない／Studio Pro だと動かない**
→ [ARA ランチャー](#使い方画面で操作する)を使ってください。

**Synthesizer V を使う方へ**（Synthesizer V Studio 2 Pro 2.3.1 で確かめました）
- ランチャーで起動すると、Synthesizer V は Studio Pro を「Studio One」と認識します。普段の起動では「Unknown」（不明なソフト）です。Synthesizer V の「Menu → ヘルプ → バージョン情報」の「ホスト」欄で確かめられます。
- 2.3.1 では、普段の起動でも ARA（フルモード）で歌わせることができ、書き出した音もどちらの起動でもまったく同じでした。以前の版（2.1〜2.2）では、普段の起動だとフルモードが使えなかったという報告があります。古い版を使っている方や、今後の版で認識が厳しくなったときに、ランチャーが役に立ちます。
- Synthesizer V を入れて保存したソングは、どちらの起動で作っても、どちらの起動で開いても、歌声が残りました。

<p><img src="docs/images/sv-host-studio-one-ja.png" alt="ホスト欄：Studio One"> <img src="docs/images/sv-host-unknown-ja.png" alt="ホスト欄：Unknown"></p>

左：ランチャーで起動したとき　右：普段の起動のとき

**B. イベントのつなぎ目で、音が急に大きくなる・二重に聞こえる**
（Melodyne で直した音程が、元に戻ったように聞こえることもあります）
- **原因**：つなぎ目からクロスフェードが消えて、前の音と次の音が両方とも最後まで鳴っています。次のような操作で起きます。
  - クロスフェードの重なりの中で、イベントを分割（Alt+X）した
  - フェードのつまみを動かしすぎた
  - イベントの端を伸ばして、次のイベントに重ねただけになっている
- **直し方**：つながっているイベントを全部選んで、**X キー**を押してください。
- Melodyne の編集は消えていません。X を押せば、元どおりに聞こえます。

<p><img src="docs/images/split-lost-fade-ja.png" alt="クロスフェードの中で分割した直後"></p>

クロスフェードの重なりの中で Alt+X で分割した直後です。右のイベントにフェードインがありません。

**C. 言葉の終わり（語尾）が、途中で消える・切れる**
特に「さっきまで聞こえていたのに、レンダーしたら消えた」「別のテイクと入れ替えたら消えた」というときです。
- **原因**：前のイベントの語尾が、次のイベントの下に潜り込んで重なっています。Melodyne が入っているあいだは、その部分も鳴ります。ところがレンダーしたり、Melodyne なしのイベントに入れ替えたりすると、次のイベントに隠れて鳴らなくなります。
- **直し方**：重なっているイベントを選んで、**X キー**を押してください。語尾が次の音へなめらかに切り替わります。
- 別の方法として、トラックのインスペクターで「オーバーラップを再生」をオンにしても語尾は鳴ります。ただし、そのトラックでは重なった部分がすべて両方鳴るので、別のつなぎ目で音が二重になることがあります。ふだんは X キーがおすすめです。

<p><img src="docs/images/play-overlaps-ja.png" alt="トラックのインスペクターの「オーバーラップを再生」"></p>

**D. Melodyne を入れたイベントで、フェードやイベントの音量がうまく効かない**
- **原因**：イベントの音量とフェードが、Melodyne の処理の**前**にかかる設定になっています。
- **直し方**：イベントを選び、インスペクターの「イベントFX」欄で、「テイル」の左のアイコンをオレンジ（オン）にしてください。新しく Melodyne を入れるときに自動でオンにしたい場合は、[フェード設定スクリプト](#フェード設定スクリプトmelodyne)を使ってください。
- Studio Pro 8.2.2 では、いつもの「Melodyneで編集」（Ctrl+M）でも、最初からオンになっていました。

<p><img src="docs/images/eventfx-tail-on-ja.png" alt="テイルの左のアイコンがオレンジ（オン）"> <img src="docs/images/eventfx-tail-off-ja.png" alt="テイルの左のアイコンが白（オフ）"></p>

左：オン（オレンジ）　右：オフ（白）

**E. 配信で、Studio Pro の画面が黒くなる／プラグインの画面が映らない**
→ [配信ソフトで画面を取り込んでいる場合](#配信ソフトで画面を取り込んでいる場合)を見てください。

**迷ったときは**：Melodyne を入れたイベントを重ねたり分割したりしたあとは、つながっているイベントを全部選んで X キーを押す、と覚えておくと安心です。B と C のどちらにも効きます。

## フェード設定スクリプト（Melodyne）

1. 画面で「Melodyne のフェード対策スクリプトも入れる」にチェックを入れて「作成」を押し、Studio Pro を起動し直します。
2. コマンド「Audio → Insert Event FX (Volume after FX)」が増えます。オーディオイベントを選んでこのコマンドを実行すると、「Process Volume after Event Effects」がオンの状態で Melodyne が入ります。
3. マクロで使う場合は、`Macros\Melodyne (Volume after FX).studioonemacro` を、下の「マクロの読み込み方」のとおりに読み込みます。キーボードショートカットを割り当てておくと、いつもの「Melodyneで編集」の代わりに使えます。

### マクロの読み込み方

1. Studio Pro のメニュー「Studio Pro → マクロオーガナイザー」を開きます。
2. 下の「マクロフォルダーをエクスプローラー/Finderに表示」を押して、開いたフォルダに、使いたいマクロのファイル（`.studioonemacro`）をコピーします。
3. マクロオーガナイザーの「再読み込み」を押すと、一覧に出ます。
4. 「Studio Pro → キーボードショートカット...」で、「マクロ」の中にあるそのマクロを選び、キーを入れて「アサイン」を押します。イベントを選んでそのキーを押すと実行できます。

<p><img src="docs/images/macro-organizer-ja.png" alt="マクロオーガナイザー" width="420"></p>

Studio Pro 8.2.2 のマクロオーガナイザーには「インポート」のボタンが無く、この方法で読み込めました。

### Melodyne 以外のプラグインで使う

Synthesizer V など、ほかのプラグインでも同じように「オンの状態で入れる」マクロを作れます。

1. 自動化したいプラグインを、いつもどおりイベント FX に入れて、ソングを保存します（音を入れたり編集したりしなくてかまいません）。
2. 画面の「ほかのプラグイン用のマクロを作る...」を押して、そのソング（`.song`）を選びます。
3. ソングに入っているイベント FX ごとに、「プラグイン名 (Volume after FX)」というマクロが `Macros` フォルダにできます。フォルダが自動で開きます。
4. 使いたいマクロを、上の「マクロの読み込み方」のとおりに読み込みます。

- ソングは読むだけで、書き換えません。
- 同じ名前のマクロがすでにあるときは、上書きせずに残します。

### 気をつけること

- Studio Pro 8.2.2 では、標準の「Melodyneで編集」（Ctrl+M）でも、この設定は最初からオンでした。このコマンドが役に立つのは、ほかの入れ方（オフのまま入る方法）を使う場合と、以前の版で作ったソングです。
- インスペクターの「イベントFX」欄で、「テイル」の左のアイコンがこの設定です（オレンジ = オン、白 = オフ）。
- すでに Melodyne が入っているイベントは、イベントを選んでインスペクターの「Process Volume after Event Effects」に手でチェックを入れてください（このスクリプトは、新しく入れるときだけオンにします）。
- **このスクリプトでは、症状 B・C は直りません。** B・C は X キーで直してください。

## 配信ソフトで画面を取り込んでいる場合

配信ソフトの「ウィンドウキャプチャ」は、取り込むウィンドウを exe の名前込みで覚えていることが多いです。ランチャーで起動すると exe の名前が `Studio One.exe` になるので、今までのソースが Studio Pro を見つけられず、**配信画面が黒くなることがあります**。

- ソースの設定でウィンドウを選び直し、`[Studio One.exe]` のほうを選んでください。
- 普段の起動とランチャーでの起動を使い分けるなら、ソースを2つ用意しておくと安心です。
- 「画面キャプチャ」（モニター全体）で取り込んでいる場合は、影響はありません。

プラグインの画面が視聴者に映らないときは、次も確かめてください。
- プラグインを別ウィンドウで開くと、ウィンドウキャプチャには映りません。Studio Pro の中に開くか、画面キャプチャを使ってください。
- Studio Pro の中に開いても中身が黒や空になるときは、キャプチャ方法を「Windows 10 (1903以降)」などの新しい方式に切り替えてください。

## アンインストール（元に戻す）

画面の「アンインストール...」を押します（確認画面の初期の選択は「いいえ」です）。このツールが作ったものだけを、**ごみ箱へ**移します。

- Studio Pro のフォルダの `Studio One.exe`（ハードリンク）
- デスクトップとスタートメニューのショートカット（前の版の名前のものも含みます）
- フェード設定スクリプト（Studio Pro のフォルダの `Scripts\cbapps.volumeafterfx.package`）
- 画面で選んだ言語の設定（`%APPDATA%\CBApps\ARA Helper for Studio Pro`）

あるゲームのアンインストールで、関係ないフォルダの中身まで消えてしまった出来事がありました。そうならないよう、このツールは自分で作ったファイルを名前で1つずつ確かめて、ごみ箱へ移すだけにしています。完全には消さないので、間違えても取り戻せます。Studio Pro 本体と設定はそのまま残ります。

**読み込んだマクロは、Studio Pro の中で消してください。** マクロフォルダにコピーしたマクロは、このツールでは消しません。Studio Pro のマクロオーガナイザーを開き、「〜 (Volume after FX)」のマクロを選んで「削除」を押してください。キーボードショートカットを割り当てた場合は、先に「Studio Pro → キーボードショートカット...」で、「マクロ」の中のそのマクロを選び、キーを選んで「削除」を押して外してください。私たちのテストでは、マクロオーガナイザーの「削除」でマクロフォルダのファイルは消えましたが、ショートカットは残っていて、同じマクロを読み込み直すと元に戻りました。

展開したフォルダ（`ARA_Helper_for_Studio_Pro`）は、最後に手でごみ箱へ移してください。ツールが作ったマクロのファイルも、このフォルダの中にあるので一緒に片付きます。

## 動作環境

- Windows 11 / Windows PowerShell 5.1
- Fender Studio Pro 8.2.2（Studio Pro のフォルダが NTFS のドライブにあること）
- 確かめたプラグイン：Melodyne 5、Synthesizer V Studio 2 Pro 2.3.1

## そのほか

- **データ**：このツールは、ユーザーのデータを一切集めません。インターネットにもつなぎません。保存するのは、画面で選んだ言語だけです。
- **更新**：更新の確認や自動更新の機能は無く、付ける予定もありません。新しい版は [Releases](../../releases) から自分でダウンロードしてください。

## ライセンス・クレジット

- [MIT License](LICENSE)
- 開発者: ChromeBread feat. BlackDream
- Fender、Studio Pro、Studio One は Fender Musical Instruments Corporation の、Melodyne は Celemony Software GmbH の、Synthesizer V は Dreamtonics Co., Ltd. の商標または登録商標です。

---

## 詳しい説明（開発者向け）

ここから先は、もう少し詳しく知りたい方や、Studio Pro 用のスクリプトやツールを作る方に向けた説明です。どれも、Studio Pro を普通に操作し、書き出した音を測るテストで確かめたことです。

### ファイルの構成

| ファイル | 役目 |
|---|---|
| `ARAHelper.ps1` | 本体（コマンド版）。ハードリンク、ショートカット、スクリプトの導入と、アンインストール |
| `ARAHelperGUI.ps1` | 画面版。`ARAHelper.ps1` を同じプロセスの中で呼びます |
| `ARAHelper.exe` | exe 同梱版だけ。`ARAHelperGUI.ps1` を、コンソールの窓を出さずに開きます。ソースは `launcher\Launcher.cs` |
| `lang\` | 各言語の文章。`en.psd1` が基本で、ほかの言語に無い項目は英語で出ます |
| `FadeFix\` | フェード設定スクリプトの中身。導入するときに zip にまとめて、Studio Pro の `Scripts` フォルダへ入れます |
| `Macros\` | 上のコマンドを呼ぶユーザーマクロ（Melodyne 用を同梱。ほかのプラグイン用は「ほかのプラグイン用のマクロを作る...」でここに作られます） |
| `tools\` | テスト用のスクリプト（テスト信号の作成、音量の測定、音程の測定）。配布 zip には入りません |
| `docs\images\` | この README の画面の画像 |
| `build.ps1` | 配布用の zip を作ります。配布 zip には入りません |

### コマンドで使う

```powershell
powershell -ExecutionPolicy Bypass -File .\ARAHelper.ps1 [オプション]
```

| オプション | 内容 |
|---|---|
| （なし） | Studio Pro を自動で探し、ハードリンクとデスクトップのショートカットを作ります |
| `-Path "D:\Apps\Studio Pro 8"` | 場所を指定します（フォルダでも exe でもかまいません） |
| `-StartMenu` | スタートメニューにもショートカットを作ります |
| `-InstallFadeFix` | フェード設定スクリプトを `Scripts` フォルダに入れます |
| `-MacroFromSong "曲.song"` | ソングに入っているイベント FX ごとに、フェード設定スクリプトを呼ぶマクロを `Macros` フォルダに作ります（Studio Pro の場所も管理者権限も要りません） |
| `-NoLaunch` | 最後に「今すぐ起動しますか？」と聞きません |
| `-Language ja` | メッセージの言語（`en` / `ja` / `ko` / `id` / `fr` / `zh-TW`）。指定しないときは、画面で選んだ言語、次に Windows の表示言語 |
| `-Uninstall` | 作ったもの（ハードリンク、ショートカット、フェード設定スクリプト、言語の設定）をごみ箱へ移します |

- 自動では `C:\Program Files\Fender\Studio Pro 8\` と `C:\Program Files\Fender\Studio Pro\` を探します。見つからないときは、フォルダを入力するよう求められます。
- Program Files への書き込みには管理者権限が必要です。権限が足りないときは確認画面が出ます。

### フェード設定スクリプトを手で作る（コピー＆ペースト用）

ツールを使わずに、同じスクリプトとマクロを自分で作れます。中身はここに載せたものがすべてです。

1. 好きな場所に `FadeFix` というフォルダを作り、次の3つのファイルを UTF-8 で保存します。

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

2. `FadeFix` の**中にある3つのファイル**を選んで（フォルダごとではなく）、右クリック →「圧縮先」→「ZIP ファイル」で zip にし、名前を `cbapps.volumeafterfx.package` に変えます。
3. Studio Pro を閉じて、Studio Pro のフォルダの `Scripts` フォルダ（ふつうは `C:\Program Files\Fender\Studio Pro 8\Scripts`）にコピーします。管理者の許可を求められたら「続行」を押します。
4. Studio Pro を起動すると、コマンド「Audio → Insert Event FX (Volume after FX)」が増えます。
5. マクロは、次の内容を `Melodyne (Volume after FX).studioonemacro` という名前で保存し、[マクロの読み込み方](#マクロの読み込み方)のとおりに読み込みます。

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

ほかのプラグインで使うときは、`cid` の値をそのプラグインのクラス ID に、`title` の名前もそのプラグインの名前に書き換えます。クラス ID は、そのプラグインをイベント FX に入れてソングを保存し、`.song` ファイルをコピーして拡張子を `.zip` に変えると（ソングの中身は zip です）、中の `Song\mediapool.xml` に `classID="{...}"` として書かれています。`tail` はイベント FX のテイルの秒数で、0 のときは変えません。

### ARA ランチャーの仕組み

- 私たちのテストでは、一部の ARA プラグインが、Studio Pro をどの exe の名前で起動したかによって、つなぎ先のソフトの認識を変えていました。Synthesizer V Studio 2 Pro 2.3.1 の場合、バージョン情報の「ホスト」欄は、`Studio Pro.exe` で起動すると「Unknown」、`Studio One.exe` で起動すると「Studio One」でした。
- そこでランチャーは、Studio Pro のフォルダに `Studio One.exe` という NTFS のハードリンクを作り、それを起動します。実体は同じファイルなので、容量は増えません。
- ハードリンクは、作った時点のファイルを指します。Studio Pro を更新すると古いファイルを指したままになるので、作り直しが必要です。ランチャーは `fsutil hardlink list` で同じファイルかを確かめ、古ければごみ箱へ移して作り直します。
- 設定のフォルダは exe の名前に関係なく共有されます。変わるのはログのファイル名だけで、`Studio Pro.log` の代わりに `Studio One.log` に書かれます。

Synthesizer V では、次の手順で確かめました。
1. 1kHz の小さなテスト音（`quiet_1k.wav`）のイベントに、Synthesizer V の ARA プラグインをイベント FX として入れる
2. 声を選び、ピアノロールに音符を入れる
3. 書き出して、1kHz のまま（素通し）か、歌声に置き換わったか（音量が約 -43dB から約 -23dB に上がり、音符の音程の倍音が出る）を見る
4. 保存して開き直し、もう一方の exe の名前でも開いて、書き出した音を比べる（すべて同じ値でした）

### 症状 B・C が起こる理由

テストで分かった事実と、そこからの推測を分けて書きます。

**事実（Studio Pro 8.2.2、Melodyne 5 で確認）**

1. 同じトラックでイベントが重なると、ふつうのイベントは**上（後ろ）のイベントだけが鳴ります**。下になった部分は鳴りません。
2. ARA（Melodyne）をイベント FX に入れたイベントは、**下になっても鳴ります**。クロスフェードがなければ、重なりの区間では両方の音が足し合わされます。
3. 重なった部分が鳴るかどうかは、**下になった側に ARA が入っているかどうか**だけで決まります。上の側は関係ありません。

   | 下（前）のイベント | 上（後ろ）のイベント | 重なった下の音 |
   |---|---|---|
   | なし | なし | 鳴らない |
   | なし | Melodyne | 鳴らない |
   | Melodyne | なし | 鳴る |
   | Melodyne | Melodyne | 鳴る |
   | Melodyne → レンダー後 | なし | 鳴らない |
   | Pro EQ（ARA ではないイベント FX） | なし | 鳴らない |

   トラックの「オーバーラップを再生」をオンにすると、ARA がなくても、下になった部分が鳴ります（レンダー後のイベントで確認）。

4. クロスフェードの重なりの中で分割すると、分割でできた右側のイベントにはフェードインが残りません。ARA の有無に関係ない動きですが、ふつうのイベントなら 1 のとおり上だけが鳴るので気づきません。ARA のイベントでは 2 のとおり両方鳴るので、音が二重になります。
5. 同じ録音から作った2つのイベントを、ずれなく重ねて両方鳴らすと、同じ波形が足されて約 +6dB になります（測った値は +5〜6dB）。
6. 書き出し（オフライン処理）と、再生した音をループバックで録ったものは、すべての条件で一致しました。
7. 「Process Volume after Event Effects」のオン・オフは、1〜5 に影響しませんでした。
8. 1〜5 は、テスト用の音で確かめました。

**推測（中のしくみは確かめていません）**

ARA は、プラグインが元の録音ファイルを自分で読み、担当する区間の音を自分で作る仕組みだと一般に説明されています。そのため、Studio Pro が「下になった部分は鳴らさない」ようにしても、プラグインが出す音には効かないのだと考えられます。ARA ではない Pro EQ では隠れたので（事実 3 の表）、ARA に特有の動きだというところまでは確かめました。

**症状とのつながり**

- 症状 B（二重になる）：事実 2・4・5 の組み合わせです。
- 症状 C（語尾が消える）：事実 1・3 です。Melodyne が入っていて鳴っていた語尾が、レンダーなどで ARA が外れたとたんに隠れます。

**ツールを作る方へ**：Melodyne のイベントがクロスフェードなしで重なっている箇所を知らせる、またはクロスフェードを付けるスクリプトが考えられます（このリポジトリにはまだありません）。作る場合は、ARA のイベントでは「重なり＝両方鳴る」、ふつうのイベントでは「重なり＝上だけ鳴る」と扱いが変わる点に注意してください。

### テスト方法

**1. テスト用の音を作る**（Python 3）

```powershell
python tools\make_test_tones.py <出力フォルダ>
```

| ファイル | 中身 | 使い道 |
|---|---|---|
| `step_tone.wav` | 0.5 秒ごとに音程が変わる音（8 秒、-14dBFS で一定） | 音量の変化を見る。Melodyne が音符として分けて認識できる |
| `sustain_tone.wav` | ラ（A3）を 3 秒伸ばした音 | 語尾を縮めたり伸ばしたりする |
| `quiet_1k.wav` | 1kHz の小さな音（-43dBFS） | 別の録音として重ねる。下の音が鳴っているか（約 -14dB）、隠れたか（約 -43〜-46dB）がすぐ分かる |

**2. Studio Pro で条件を作る**

テンポ 120、4/4 で、1 小節 = 2 秒です。たとえば症状 C は、次の手順で再現できます。

1. `step_tone.wav` を置き、3 小節目で分割して、後ろを消す（0〜4 秒）
2. 2.3 小節（3 秒）の位置に `quiet_1k.wav` を同じトラックへ置き、3〜4 秒を重ねる
3. 条件ごとに書き出して比べる：Melodyne なし ／ 前だけ Melodyne ／ 後ろだけ Melodyne ／ 両方 ／ 前をレンダーした後 ／ レンダー後に X

**3. 書き出して測る**

```powershell
python tools\levels.py mixdown.wav                # 20ms ごとの音量。中央値から 1.5dB 以上ずれた区間を表示
python tools\pitch.py step_tone.wav mixdown.wav   # 0.1 秒ごとに、元の音から何半音ずれたか（numpy が必要）
```

**4. 再生した音も録る**

書き出しはオフライン処理なので、その場で再生した音と違う可能性があります。オーディオインターフェースのループバック入力を録音して比べます。ASIO で鳴らしている場合、Windows 側（WASAPI ループバック）からは録れません。

```powershell
# 例：ループバック入力を 11 秒録る（録り始めてから Studio Pro で再生する）
ffmpeg -f dshow -i "audio=<ループバック入力の名前>" -t 11 -ac 1 -ar 48000 live.wav
```

**つまずきやすい点**

- **音量だけの編集では区別できません**：Melodyne で音符を -6dB にして試すと、「編集が外れて元の音量に戻った」場合も、「同じ音が二重になった（+6dB）」場合も、同じ値になります。**音程を動かして**試してください。
- **比べる相手を用意する**：同じ操作を、Melodyne なしのイベントでも行ってください。事実 1 と 2 の違いが見えます。
- **同じ録音どうしと、別の録音どうしを分ける**：同じ録音どうしは波形が一致するので +6dB になります。別の録音どうしは、そうなりません。
- **元のファイルではなく、書き出したものどうしを比べる**：音声ファイルを読み込むと、Studio Pro がファイルのテンポに合わせて、イベントを少し伸び縮みさせることがあります（試したファイルでは 4.34 秒が約 4.5 秒になりました）。同じソングで、条件だけを変えて書き出したものどうしを比べてください。
- **書き出し先はソングごと**：新しいソングでは、そのソングの `Mixdown` フォルダに書き出されます。
- **日本語入力がオンだと、ショートカットが効きません**：キー操作で試すときは、IME をオフにしてください。

### 配布物の作り方

```powershell
powershell -ExecutionPolicy Bypass -File .\build.ps1 1.1.0
```

- `dist\1.1.0\` に、`ARA_Helper_for_Studio_Pro_1.1.0.zip`（スクリプトだけ）と `ARA_Helper_for_Studio_Pro_1.1.0_exe.zip`（`ARAHelper.exe` 入り）を作ります。古いファイルが混ざらないよう、そのフォルダがもうあるときは止まります。先に別の場所へ移してください。
- `ARAHelper.exe` は、Windows に入っている C# コンパイラー（.NET Framework 4）で `launcher\Launcher.cs` から作ります。何もインストールしなくてかまいません。
- `ARAHelper.ps1` と `ARAHelperGUI.ps1` の先頭の版数、exe のファイルバージョンが、指定した版数と違うときは止まります。
- `.ps1` と `lang\*.psd1` は UTF-8（BOM 付き）で保存してください。Windows PowerShell 5.1 は、BOM が無いと英語以外の文字を読み違えます。
- フェード設定スクリプトの `.package` は、導入するときに `FadeFix` フォルダの中身を zip にまとめて作ります。配布物には入れません。
