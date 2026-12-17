# ARA Helper for Studio Pro

[English](README.md) | [日本語](README.ja.md) | [한국어](README.ko.md) | [Bahasa Indonesia](README.id.md) | [Français](README.fr.md) | **繁體中文**

一組工具與說明，給在 Fender Studio Pro 8 中使用 Melodyne 或 Synthesizer V 等 ARA 外掛的人。

- **ARA 啟動器**：建立一個以「Studio One.exe」名稱啟動 Studio Pro 的捷徑，讓為 Studio One 製作的 ARA 外掛能正確辨識宿主。
- **淡入淡出設定腳本**：在把 Melodyne（或你選擇的其他外掛）加入為 Event FX 時，自動開啟「Process Volume after Event Effects」。
- **依症狀的解決方法**：在使用 Melodyne 的事件上，「事件接縫處聲音變大」與「字尾消失」的原因與解決方法。

不會修改 Studio Pro 本身的檔案。只會新增檔案，所以隨時都能乾淨地還原。

> 這是個人製作的非官方工具，與 Fender、Celemony、Dreamtonics 無關。
> 這裡寫的內容，全部來自我們自己的測試：照平常方式使用 Studio Pro，並反覆測量匯出的音訊。

Studio Pro 的選單與按鈕名稱依英文顯示書寫。

## 準備

[Releases](../../releases) 有兩個下載檔。除了 `ARAHelper.exe` 之外，內容都相同。

| 檔案 | 適合 |
|---|---|
| `ARA_Helper_for_Studio_Pro_1.1.0_exe.zip` | 大多數人。按兩下 `ARAHelper.exe` 即可開啟視窗 |
| `ARA_Helper_for_Studio_Pro_1.1.0.zip` | 不想執行 exe 的人。從 PowerShell 腳本開啟視窗 |

1. 下載其中一個，解壓縮到任意位置。
2. 第一次使用前：
   - **exe 版**：`ARAHelper.exe` 沒有數位簽章，因此 Windows SmartScreen 或防毒軟體可能會發出警告。出現「Windows 已保護您的電腦」時，請按「其他資訊」→「仍要執行」。`ARAHelper.exe` 只是不顯示主控台視窗地開啟同一資料夾中的 `ARAHelperGUI.ps1`。所有處理都由腳本進行，內容可以用文字閱讀。
   - **腳本版**：對 `ARAHelper.ps1` 與 `ARAHelperGUI.ps1` 按右鍵 →「內容」→ 勾選下方的「解除封鎖」→「確定」。Windows 有時會為了保險起見封鎖從網路下載的腳本。這個操作就是解除封鎖。

視窗與訊息可以用 English、日本語、한국어、Bahasa Indonesia、Français、繁體中文顯示。請在視窗右上角的「Language」中選擇。第一次開啟時，會使用 Windows 的顯示語言（都不符合時為 English）。

## 使用視窗

按兩下 `ARAHelper.exe`（exe 版）。腳本版則對 `ARAHelperGUI.ps1` 按右鍵，選擇「用 PowerShell 執行」。

1. 確認「Studio Pro 的位置」。若是空的，用「瀏覽...」選擇 `Studio Pro.exe`。
2. 勾選需要的選項，按「建立」。需要系統管理員權限時，會詢問是否以系統管理員身分重新開啟視窗。
3. 按「啟動」，以 Studio One.exe 啟動。之後可以從桌面的「Studio Pro (ARA Helper)」捷徑啟動。

<p><img src="docs/images/tool-window-en.png" alt="ARA Helper 的視窗" width="280"></p>

**更新 Studio Pro 後，請再按一次「建立」。** 舊的連結會移到資源回收筒，並重新建立。

**如何確認是以 Studio One.exe 執行**
- 在工作管理員中開啟「詳細資料」分頁。若「名稱」欄顯示 `Studio One.exe`，就成功了。
- 「處理程序」分頁與視窗標題仍會顯示「Studio Pro」。因為是同一個檔案，這是正常的。

<p><img src="docs/images/taskmgr-details-ja.png" alt="工作管理員詳細資料分頁中的 Studio One.exe"></p>

設定（`%APPDATA%\Fender\Studio Pro 8`）與平常的 Studio Pro 共用。

## 依症狀排除問題

### 先了解幾個詞

| 詞 | 意思 |
|---|---|
| 事件 | 音軌上的一塊音訊（畫有波形的部分）。 |
| 交叉淡化 | 兩個事件重疊處，前一個聲音漸弱、下一個聲音漸強，讓兩者順暢相接。重疊處會出現「X」形狀的線。 |
| X 鍵 | 選取事件後按 X，會在重疊處與接縫加上交叉淡化（與選單中的「Create Crossfades」相同）。 |
| 算繪（Render） | 把在 Melodyne 等中編輯過的聲音寫成一般音訊檔，並以它取代事件。使用 Inspector 的 Event FX 區塊中的按鈕進行。 |

<p><img src="docs/images/crossfade-before-en.png" alt="只是重疊的兩個事件（沒有交叉淡化）"> <img src="docs/images/crossfade-after-en.png" alt="按下 X 之後（重疊處有交叉淡化）"></p>

左：只是重疊的事件。右：兩者都選取並按下 X 之後。

### 症狀與解決方法

**A. ARA 外掛只能使用部分功能／在 Studio Pro 中無法運作**
→ 請使用 [ARA 啟動器](#使用視窗)。

**給 Synthesizer V 使用者**（以 Synthesizer V Studio 2 Pro 2.3.1 確認）
- 用啟動器啟動時，Synthesizer V 會把 Studio Pro 辨識為「Studio One」。平常啟動時則顯示「Unknown」。可在 Synthesizer V 的 Menu → Help → About 的「Host」欄確認。
- 在 2.3.1 中，即使平常啟動，完整 ARA 模式也能運作，兩種方式匯出的音訊也完全相同。舊版（2.1–2.2）有報告指出平常啟動時完整模式無法運作。若你使用舊版，或未來版本變得更嚴格，啟動器就能派上用場。
- 用 Synthesizer V 儲存的歌曲，不論用哪種方式建立或開啟，歌聲都保留著。

<p><img src="docs/images/sv-host-studio-one-ja.png" alt="Host 欄：Studio One"> <img src="docs/images/sv-host-unknown-ja.png" alt="Host 欄：Unknown"></p>

左：用啟動器啟動。右：平常啟動。（「ホスト」就是「Host」。）

**B. 事件接縫處聲音突然變大或聽起來變成兩層**
（在 Melodyne 修正過的音高，也可能聽起來像是回到原本的樣子。）
- **原因**：接縫處的交叉淡化不見了，前一個聲音與下一個聲音都一直響到最後。會在以下這類操作之後發生：
  - 在交叉淡化的重疊處內分割事件（Alt+X）
  - 把淡入淡出的控點拖得太遠
  - 拉長事件邊緣，結果只是和下一個事件重疊
- **解決方法**：選取所有相連的事件，按 **X 鍵**。
- 你的 Melodyne 編輯沒有消失。按下 X 後就會恢復正常。

<p><img src="docs/images/split-lost-fade-en.png" alt="在交叉淡化內分割之後"></p>

在交叉淡化的重疊處內用 Alt+X 分割之後。右側的事件沒有淡入。

**C. 字尾消失或被切斷**
特別是「剛才還聽得到，算繪後就消失了」或「換成另一個 take 後消失了」的情況。
- **原因**：前一個事件的字尾藏在下一個事件的底下重疊著。事件上有 Melodyne 時，那部分仍會發聲。但算繪之後，或換成沒有 Melodyne 的事件後，就會被下一個事件遮住而不再發聲。
- **解決方法**：選取重疊的事件，按 **X 鍵**。字尾會順暢地接到下一個聲音。
- 另一種方法是在音軌的 Inspector 中開啟「Play overlaps」，字尾也會發聲。但這樣該音軌所有重疊處都會兩個聲音一起響，可能讓其他接縫變成兩層。通常建議使用 X 鍵。

<p><img src="docs/images/play-overlaps-en.png" alt="音軌 Inspector 中的 Play overlaps"></p>

**D. 在使用 Melodyne 的事件上，淡入淡出或事件音量無法正常作用**
- **原因**：事件音量與淡入淡出被設定成在 Melodyne 處理**之前**套用。
- **解決方法**：選取事件，在 Inspector 的 Event FX 區塊中，把「Tail」左邊的圖示變成橘色（開啟）。若想在每次加入 Melodyne 時自動開啟，請使用[淡入淡出設定腳本](#淡入淡出設定腳本)。
- 在 Studio Pro 8.2.2 中，平常的「Edit with Melodyne」（Ctrl+M）就已經會開啟它。

<p><img src="docs/images/eventfx-tail-on-en.png" alt="Tail 左邊的圖示為橘色（開啟）"> <img src="docs/images/eventfx-tail-off-en.png" alt="Tail 左邊的圖示為白色（關閉）"></p>

左：開啟（橘色）。右：關閉（白色）。

**E. 直播時 Studio Pro 視窗變黑／外掛視窗沒有顯示**
→ 請看[用直播軟體擷取畫面時](#用直播軟體擷取畫面時)。

**不確定時**：在重疊或分割使用 Melodyne 的事件之後，選取所有相連的事件並按 X。B 與 C 都能解決。

## 淡入淡出設定腳本

1. 在視窗中勾選「同時安裝 Melodyne 的淡入淡出腳本」，按「建立」，然後重新啟動 Studio Pro。
2. 會出現新指令「Audio → Insert Event FX (Volume after FX)」。選取音訊事件並執行，就會在「Process Volume after Event Effects」已開啟的狀態下加入 Melodyne。
3. 若要當作巨集使用，請依下方「載入巨集」的方式載入 `Macros\Melodyne (Volume after FX).studioonemacro`。指定鍵盤快速鍵後，就能取代平常的「Edit with Melodyne」使用。

### 載入巨集

1. 從 Studio Pro 的選單開啟「Studio Pro → Macro Organizer」。
2. 按下方的「Show Macros Folder in Explorer/Finder」，把想用的巨集檔（`.studioonemacro`）複製到開啟的資料夾中。
3. 在 Macro Organizer 中按「Refresh」，巨集就會出現在清單中。
4. 在「Studio Pro → Keyboard Shortcuts...」中，選取「Macros」底下的巨集，輸入按鍵後按「Assign」。選取事件並按下該鍵即可執行。

<p><img src="docs/images/macro-organizer-en.png" alt="Macro Organizer" width="420"></p>

Studio Pro 8.2.2 的 Macro Organizer 沒有「Import」按鈕；用這個方法可以成功載入。

### 用於 Melodyne 以外的外掛

你也可以為 Synthesizer V 或其他外掛製作相同的巨集。

1. 照平常方式把想自動化的外掛加入為 Event FX，然後儲存歌曲（不需要錄音或編輯任何東西）。
2. 按「為其他外掛製作巨集...」，選擇那首歌曲（`.song`）。
3. 歌曲中的每個 Event FX，都會在 `Macros` 資料夾中產生名為「外掛名稱 (Volume after FX)」的巨集。資料夾會自動開啟。
4. 依上方「載入巨集」的方式載入想用的巨集。

- 歌曲只會被讀取，不會被修改。
- 若已有同名的巨集，會維持原樣。

### 小知識

- 在 Studio Pro 8.2.2 中，標準的「Edit with Melodyne」（Ctrl+M）就已經會開啟這個設定。這個指令適用於用其他方式加入外掛而設定保持關閉的情況，以及舊版建立的歌曲。
- 在 Inspector 的 Event FX 區塊中，「Tail」左邊的圖示就是這個設定（橘色 = 開啟，白色 = 關閉）。
- 已經有 Melodyne 的事件，請選取事件後在 Inspector 中手動勾選「Process Volume after Event Effects」（腳本只會在加入外掛時開啟它）。
- **這個腳本無法解決症狀 B 與 C。** 那些請用 X 鍵解決。

## 用直播軟體擷取畫面時

直播軟體的視窗擷取，常會把視窗連同 exe 名稱一起記住。用啟動器啟動時，exe 名稱會變成 `Studio One.exe`，所以既有的來源可能找不到 Studio Pro，**直播畫面可能變成黑畫面**。

- 開啟來源設定，重新選擇視窗，選標示 `[Studio One.exe]` 的那個。
- 若會在平常啟動與啟動器之間切換，準備兩個來源比較保險。
- 顯示器擷取（整個螢幕）不受影響。

若觀眾看不到外掛視窗，也請確認以下幾點：
- 以獨立視窗開啟的外掛，不會出現在視窗擷取中。請在 Studio Pro 內開啟，或使用顯示器擷取。
- 若在 Studio Pro 內也是黑的或空白，請把擷取方式換成較新的，例如「Windows 10 (1903 以上)」。

## 解除安裝

在視窗中按「解除安裝...」。確認視窗預設選擇「否」。只會把這個工具建立的東西**移到資源回收筒**：

- Studio Pro 資料夾中的 `Studio One.exe`（硬連結）
- 桌面與開始功能表的捷徑（包括以舊版名稱建立的）
- 淡入淡出設定腳本（Studio Pro 資料夾中的 `Scripts\cbapps.volumeafterfx.package`）
- 在視窗中選擇的語言設定（`%APPDATA%\CBApps\ARA Helper for Studio Pro`）

以前曾有遊戲的解除安裝程式連不相關的資料夾都刪掉了。為了不讓這種事發生，這個工具會依名稱逐一確認自己建立的檔案，然後只把它們移到資源回收筒。不會永久刪除，所以出錯也能復原。Studio Pro 本身與其設定都會保持原樣。

**載入的巨集請在 Studio Pro 中刪除。** 這個工具不會刪除你複製到巨集資料夾的巨集。開啟 Studio Pro 的 Macro Organizer，選取「... (Volume after FX)」巨集並按「Delete」。若有指定鍵盤快速鍵，請先移除：在「Studio Pro → Keyboard Shortcuts...」中，選取「Macros」底下的巨集，選取按鍵後按「Remove」。在我們的測試中，「Delete」會刪除巨集資料夾中的檔案，但快速鍵仍留著，重新載入同一個巨集時又回來了。

最後，請自行把解壓縮的資料夾（`ARA_Helper_for_Studio_Pro`）移到資源回收筒。工具建立的巨集檔也在裡面，會一起清掉。

## 系統需求

- Windows 11 / Windows PowerShell 5.1
- Fender Studio Pro 8.2.2（Studio Pro 資料夾必須位於 NTFS 磁碟）
- 測試過的外掛：Melodyne 5、Synthesizer V Studio 2 Pro 2.3.1

## 其他

- **資料**：這個工具不收集任何資料，也不連線到網路。唯一會儲存的，是你在視窗中選擇的語言。
- **更新**：沒有更新檢查或自動更新，也沒有計畫加入。新版本請自行從 [Releases](../../releases) 下載。

## 授權與致謝

- [MIT License](LICENSE)
- 開發者：ChromeBread feat. BlackDream
- Fender、Studio Pro 與 Studio One 是 Fender Musical Instruments Corporation 的商標或註冊商標。Melodyne 是 Celemony Software GmbH 的商標。Synthesizer V 是 Dreamtonics Co., Ltd. 的商標。

---

## 詳細說明（給開發者）

以下內容給想了解更多細節，或為 Studio Pro 製作腳本與工具的讀者。全部都是照平常方式操作 Studio Pro 並測量匯出的音訊而確認的。

### 檔案

| 檔案 | 用途 |
|---|---|
| `ARAHelper.ps1` | 主腳本（命令列）。硬連結、捷徑、腳本安裝、巨集與解除安裝 |
| `ARAHelperGUI.ps1` | 視窗。在同一個處理程序中呼叫 `ARAHelper.ps1` |
| `ARAHelper.exe` | 只在 exe 版中。不顯示主控台視窗地開啟 `ARAHelperGUI.ps1`。原始碼：`launcher\Launcher.cs` |
| `lang\` | 各語言的文字。以 `en.psd1` 為基準，其他語言缺少的項目會以英文顯示 |
| `FadeFix\` | 淡入淡出設定腳本的內容。安裝時壓縮後放到 Studio Pro 的 `Scripts` 資料夾 |
| `Macros\` | 呼叫上述指令的使用者巨集（內含 Melodyne 用的一個；其他外掛用的會由「為其他外掛製作巨集」在這裡產生） |
| `tools\` | 測試用腳本（產生測試訊號、測量音量、測量音高）。不包含在發行 zip 中 |
| `docs\images\` | 本 README 的畫面截圖 |
| `build.ps1` | 製作發行用的 zip。不包含在發行 zip 中 |

### 命令列

```powershell
powershell -ExecutionPolicy Bypass -File .\ARAHelper.ps1 [options]
```

| 選項 | 作用 |
|---|---|
| （無） | 自動尋找 Studio Pro，建立硬連結與桌面捷徑 |
| `-Path "D:\Apps\Studio Pro 8"` | 指定位置（資料夾或 exe） |
| `-StartMenu` | 同時建立開始功能表捷徑 |
| `-InstallFadeFix` | 把淡入淡出設定腳本放進 `Scripts` 資料夾 |
| `-MacroFromSong "song.song"` | 為歌曲中的每個 Event FX 在 `Macros` 資料夾建立巨集（不需要 Studio Pro 的位置，也不需要系統管理員權限） |
| `-NoLaunch` | 最後不詢問「要現在啟動嗎？」 |
| `-Language ja` | 訊息的語言（`en` / `ja` / `ko` / `id` / `fr` / `zh-TW`）。未指定時，依序使用在視窗中選擇的語言、Windows 的顯示語言 |
| `-Uninstall` | 把建立的東西（硬連結、捷徑、淡入淡出設定腳本、語言設定）移到資源回收筒 |

- 會尋找 `C:\Program Files\Fender\Studio Pro 8\` 與 `C:\Program Files\Fender\Studio Pro\`。找不到時會詢問資料夾。
- 寫入 Program Files 需要系統管理員權限。沒有權限時會出現確認視窗。

### 自己動手製作淡入淡出設定腳本（複製貼上用）

不使用工具，也能自己做出相同的腳本與巨集。內容就是這裡列出的全部。

1. 在任意位置建立名為 `FadeFix` 的資料夾，並以 UTF-8 儲存以下三個檔案。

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

2. 選取 `FadeFix` **裡面的三個檔案**（不是資料夾本身），按右鍵 →「壓縮至」→「ZIP 檔案」，再把 zip 改名為 `cbapps.volumeafterfx.package`。
3. 關閉 Studio Pro，把它複製到 Studio Pro 資料夾中的 `Scripts` 資料夾（通常是 `C:\Program Files\Fender\Studio Pro 8\Scripts`）。若 Windows 要求系統管理員權限，請按「繼續」。
4. 啟動 Studio Pro，就會出現指令「Audio → Insert Event FX (Volume after FX)」。
5. 巨集請把以下內容儲存為 `Melodyne (Volume after FX).studioonemacro`，再依[載入巨集](#載入巨集)的方式載入。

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

用於其他外掛時，把 `cid` 的值改成該外掛的類別 ID，`title` 中的名稱也一併修改。要查類別 ID，請把該外掛加入為 Event FX 並儲存歌曲，複製 `.song` 檔並把副本的副檔名改成 `.zip`（歌曲就是 zip），裡面的 `Song\mediapool.xml` 會以 `classID="{...}"` 寫出。`tail` 是 Event FX 尾音的秒數，0 表示不更改。

### ARA 啟動器的運作方式

- 在我們的測試中，有些 ARA 外掛會依啟動 Studio Pro 的 exe 名稱而以不同方式辨識宿主。在 Synthesizer V Studio 2 Pro 2.3.1 中，以 `Studio Pro.exe` 啟動時 About 的「Host」欄顯示「Unknown」，以 `Studio One.exe` 啟動時顯示「Studio One」。
- 因此，啟動器會在 Studio Pro 資料夾中建立名為 `Studio One.exe` 的 NTFS 硬連結並啟動它。因為是同一個檔案，不會多佔磁碟空間。
- 硬連結指向建立連結當下的檔案。更新 Studio Pro 後仍指向舊檔案，所以必須重新建立。啟動器會用 `fsutil hardlink list` 確認是否為同一個檔案，若不是，就把舊連結移到資源回收筒並重新建立。
- 不論 exe 名稱為何，設定資料夾都是共用的。只有記錄檔名稱會改變：變成 `Studio One.log` 而不是 `Studio Pro.log`。

我們用 Synthesizer V 這樣確認：
1. 在含有小聲 1 kHz 測試音（`quiet_1k.wav`）的事件上，把 Synthesizer V 的 ARA 外掛加入為 Event FX
2. 選擇聲庫，在鋼琴捲簾中放入音符
3. 匯出，看看是否仍是 1 kHz（直接通過），或被歌聲取代（音量從約 -43 dB 升到約 -23 dB，並出現音符音高的泛音）
4. 儲存、重新開啟，也用另一個 exe 名稱開啟，比較匯出結果（全部相同）

### 症狀 B 與 C 發生的原因

測試得到的事實，與由此推出的推測，分開寫。

**事實（以 Studio Pro 8.2.2 與 Melodyne 5 確認）**

1. 同一音軌上事件重疊時，一般事件**只會播放上方（較後）的事件**。被蓋住的部分不會發聲。
2. 以 ARA（Melodyne）作為 Event FX 的事件，**被蓋住時仍會發聲**。沒有交叉淡化時，重疊處的兩個聲音會相加。
3. 被蓋住的部分是否發聲，**只取決於被蓋住的（較前）事件是否有 ARA**。上方事件沒有影響。

   | 下方（較前）事件 | 上方（較後）事件 | 被蓋住的聲音 |
   |---|---|---|
   | 無 | 無 | 無聲 |
   | 無 | Melodyne | 無聲 |
   | Melodyne | 無 | 發聲 |
   | Melodyne | Melodyne | 發聲 |
   | Melodyne → 算繪 | 無 | 無聲 |
   | Pro EQ（非 ARA 的 Event FX） | 無 | 無聲 |

   在音軌上開啟「Play overlaps」後，即使沒有 ARA，被蓋住的部分也會發聲（以算繪過的事件確認）。

4. 在交叉淡化的重疊處內分割，新產生的右側事件不會留下淡入。不論有無 ARA 都會發生，但一般事件只有上方會發聲（事實 1），所以沒人察覺。ARA 事件兩者都會發聲（事實 2），所以聲音變成兩層。
5. 由同一段錄音做成的兩個事件，完全重疊且都發聲時，相同波形相加，大約變大 +6 dB（實測 +5 到 6 dB）。
6. 離線匯出與透過 loopback 錄下的即時播放，在所有條件下都一致。
7. 開啟或關閉「Process Volume after Event Effects」，不會改變事實 1–5。
8. 事實 1–5 已用測試音確認。

**推測（我們沒有檢查內部）**

ARA 一般被描述為外掛自行讀取原始音訊檔、自己產生其區段聲音的機制。若是如此，就能解釋為什麼 Studio Pro 的「不播放被蓋住的部分」對外掛的輸出沒有效果。非 ARA 的 Pro EQ 則確實被蓋住了（事實 3 的表），所以至少確認了這是 ARA 特有的現象。

**如何導致症狀**

- 症狀 B（變成兩層）：事實 2、4、5 加在一起。
- 症狀 C（字尾消失）：事實 1 與 3。有 Melodyne 時會發聲的字尾，在 ARA 被移除（例如算繪）的瞬間就被蓋住了。

**給工具製作者**：若有腳本能找出沒有交叉淡化而重疊的 Melodyne 事件，或替它們加上交叉淡化，會很有幫助（本儲存庫還沒有）。請注意重疊的行為不同：ARA 事件是「兩者都發聲」，一般事件是「只有上方發聲」。

### 測試方法

**1. 產生測試音**（Python 3）

```powershell
python tools\make_test_tones.py <output folder>
```

| 檔案 | 內容 | 用途 |
|---|---|---|
| `step_tone.wav` | 每 0.5 秒改變音高的音（8 秒，固定 -14 dBFS） | 觀察音量變化。Melodyne 會偵測為各別的音符 |
| `sustain_tone.wav` | 持續 3 秒的 A3 | 縮短或延長字尾 |
| `quiet_1k.wav` | 小聲的 1 kHz 音（-43 dBFS） | 當作不同的錄音疊上去。一眼就能看出被蓋住的聲音是發聲（約 -14 dB）還是被蓋住（約 -43 到 -46 dB） |

**2. 在 Studio Pro 中設定條件**

速度 120、4/4 拍時，一小節 = 2 秒。例如症狀 C 可以這樣重現：

1. 放入 `step_tone.wav`，在第 3 小節分割並刪除後面（0–4 秒）
2. 在同一音軌的 2.3 小節（3 秒）放入 `quiet_1k.wav`，讓 3–4 秒重疊
3. 每個條件分別匯出並比較：無 Melodyne／只有前面有／只有後面有／兩者都有／算繪前面之後／算繪後按 X

**3. 匯出並測量**

```powershell
python tools\levels.py mixdown.wav                # level per 20 ms; shows spans more than 1.5 dB off the median
python tools\pitch.py step_tone.wav mixdown.wav   # semitones off the source every 0.1 s (needs numpy)
```

**4. 也錄下即時播放**

匯出是離線處理，可能與即時播放不同。請錄下音訊介面的 loopback 輸入來比較。若透過 ASIO 播放，Windows（WASAPI loopback）無法錄製。

```powershell
# Example: record the loopback input for 11 s (start recording, then play in Studio Pro)
ffmpeg -f dshow -i "audio=<name of your loopback input>" -t 11 -ac 1 -ar 48000 live.wav
```

**容易踩的坑**

- **只改音量的編輯無法區分情況**：若在 Melodyne 中把音符降低 6 dB 來測試，「編輯消失、回到原本音量」與「同樣的聲音變成兩層（+6 dB）」會得到相同的數字。請改為**移動音高**。
- **準備比較對象**：在沒有 Melodyne 的事件上做同樣的事。就能看出事實 1 與 2 的差別。
- **區分同一錄音與不同錄音的情況**：同一錄音會對齊並得到 +6 dB；不同錄音則不會。
- **匯出結果彼此比較，不要和原始檔比較**：匯入音訊檔時，Studio Pro 可能會為了配合檔案的速度而稍微拉長事件（我們試的檔案從 4.34 秒變成約 4.5 秒）。請比較同一首歌曲中只改變條件的匯出結果。
- **匯出資料夾依歌曲而不同**：新歌曲會匯出到自己的 `Mixdown` 資料夾。
- **日文輸入法開啟時快速鍵無效**：用按鍵測試時請關閉輸入法。

### 製作發行版本

```powershell
powershell -ExecutionPolicy Bypass -File .\build.ps1 1.1.0
```

- 在 `dist\1.1.0\` 中製作 `ARA_Helper_for_Studio_Pro_1.1.0.zip`（只有腳本）與 `ARA_Helper_for_Studio_Pro_1.1.0_exe.zip`（加上 `ARAHelper.exe`）。為了不混入舊檔案，該資料夾已存在時會停止。請先把它移走。
- `ARAHelper.exe` 是用 Windows 內建的 C# 編譯器（.NET Framework 4）從 `launcher\Launcher.cs` 編譯而成，不需要安裝任何東西。
- 若 `ARAHelper.ps1` 與 `ARAHelperGUI.ps1` 開頭的版本，或 exe 的檔案版本與指定的版本不同，就會停止。
- `.ps1` 與 `lang\*.psd1` 請以含 BOM 的 UTF-8 儲存。Windows PowerShell 5.1 讀取沒有 BOM 的非英文文字會出錯。
- 淡入淡出腳本的 `.package` 是在安裝時壓縮 `FadeFix` 資料夾產生的，不包含在發行版本中。
