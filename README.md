# Hyenavia Scripts (CreativeGrowtopia)

Koleksi script gratis CreativeGrowtopia (**Lua 5.4, v1.55+**) oleh **Hyenavia**.
Free CreativeGrowtopia (**Lua 5.4, v1.55+**) script collection by **Hyenavia**.

[Bahasa Indonesia](#bahasa-indonesia) · [English](#english) · [Discord (Mamochi)](https://discord.gg/TWfVjJU6vd)

---

## Bahasa Indonesia

> [!IMPORTANT]
> **Do Your Own Research (DYOR):** Pengaturan & cara pakai masing-masing script sepenuhnya dipelajari mandiri — silakan eksplor opsi di dalam UI script (**tidak menyediakan panduan setting satu per satu**).

### Cara Pasang di PC

**Opsi 1 — Lewat Mallow (Direkomendasikan)**
1. [Download Mallow](https://github.com/hyenavia/hyenavia-cgt/releases/latest/download/Mallow.exe) dan jalankan aplikasinya.
2. Pasang `- Hyenavia Loader CGT.lua` ke folder `scripts/` **cukup 1 kali** dengan 1 klik dari Mallow (otomatis selalu memuat Loader terbaru setiap dijalankan).
3. Buka CreativeGrowtopia **v1.55+** → **Dev Menu > Executor**.
4. Pilih `- Hyenavia Loader CGT.lua` lalu klik **Run/Execute**.
5. Pilih script yang diinginkan, lalu klik **Launch Script**.

**Opsi 2 — Manual**
1. Download `- Hyenavia Loader CGT.lua` **sekali saja** dari repository ini (otomatis memuat Loader terbaru setiap dijalankan; bisa juga copas kode Bootstrap di bawah langsung ke Executor seperti Android).
2. Masukkan ke folder `scripts/` milik CreativeGrowtopia (sebelah `CreativeGrowtopia.exe`).
3. Buka **Dev Menu > Executor**, pilih `- Hyenavia Loader CGT.lua`, lalu klik **Run/Execute**.
4. Pilih script yang diinginkan, lalu klik **Launch Script**.

### Cara Pasang di Android (Copy-Paste Mini Bootstrap)

> [!WARNING]
> File `.lua` **bukan** file arsip (`.zip`/`.rar`). Jangan buka atau ekstrak di ZArchiver agar tidak muncul **"Arsip rusak"**. Anda juga **tidak perlu** membuka folder `Android/data/com.iprogramincpp.gtrecomp` (**"Access is denied"**) — cukup gunakan metode **Mini Bootstrap** di bawah.

1. Salin kode **Mini Bootstrap** di bawah ini:
   ```lua
   -- Hyenavia Loader Bootstrap (PC & Android - Auto-Update)
   if __hyenavia_boot then return end
   __hyenavia_boot = true
   if type(MakeRequest) ~= "function" or type(RunThread) ~= "function" then
     LogToConsole("`4[Hyenavia] Requires CGT v1.55+ (MakeRequest & RunThread).")
     return
   end
   LogToConsole("`9[Hyenavia] Loading latest Loader...")
   local r = MakeRequest("https://raw.githubusercontent.com/hyenavia/hyenavia-cgt/main/core/loader.lua", "GET", {}, "", 15000)
   if r and not r.error and r.status == 200 and type(r.content) == "string" and #r.content > 0 then
     if #r.content > 1048576 then
       LogToConsole("`4[Hyenavia] Loader exceeds 1 MiB limit.")
       return
     end
     local ok, err = RunThread(r.content, "Hyenavia Loader")
     if not ok then LogToConsole("`4[Hyenavia] Launch failed: " .. tostring(err)) end
   else
     LogToConsole("`4[Hyenavia] Download failed (status=" .. tostring(r and r.status or 0) .. ")")
   end
   ```
2. Buka CreativeGrowtopia **v1.55+** → **Dev Menu > Executor**.
3. Tap **`+ Create New`** → **`Paste`**.
4. Tap **`Save As`** lalu beri nama `Hyenavia Loader.lua`.
5. Tap **`Run/Execute`** — jendela **Hyenavia Loader** terbuka otomatis. Pilih script yang diinginkan lalu tap **Launch Script**.
6. Untuk pemakaian berikutnya, cukup pilih `Hyenavia Loader.lua` di daftar kiri Executor lalu tap **`Run/Execute`** (otomatis mengunduh Loader terbaru, tidak perlu copas ulang).

### Troubleshooting

| Masalah | Penyebab & Solusi |
|---|---|
| ZArchiver menampilkan **"Arsip rusak"** | File `.lua` bukan `.zip`/`.rar`. Jangan dibuka atau diekstrak di ZArchiver; gunakan metode Mini Bootstrap di atas. |
| `Android/data/com.iprogramincpp.gtrecomp` **"Access is denied"** | Batasan keamanan penyimpanan Android 11+. Tidak perlu akses folder tersebut — cukup tempel Mini Bootstrap langsung di Executor CGT. |
| Muncul error `MakeRequest` / `RunThread` / `Sha256` unavailable | Update CreativeGrowtopia ke versi **v1.55+** (Lua 5.4). |
| `Discord Key Required` / `Invalid Key` / `Join Mamochi Server` / `UID Limit (3/3)` / `Enter a World First` | Klik **`Get Key`** di panel `#mochi-script` Discord **Mamochi**, lalu tempel sekali di Loader (**Link Discord Key** — otomatis terkunci setelah terhubung). Maks **3 UID** per akun Discord (hubungi staff jika perlu kelola slot), wajib tetap berada di server **Mamochi**, dan masuk ke world dulu sebelum launch script. |
| Android Bootstrap error `unexpected symbol near '`'` (tanda ```` ```lua ````) | Hapus **baris pertama** (\`\`\`lua) dan **baris terakhir** (\`\`\`) jika ikut tersalin dari Discord. Kode harus dimulai dari `-- Hyenavia Loader Bootstrap` dan berakhir di `end`. |
| CGT / VM crash saat Webhook aktif (Android RAM kecil / VM) | Status Webhook (Live PATCH) membuat worker thread HTTPS secara berkala. Kosongkan **Status Webhook URL** dan gunakan **Event Webhook** saja (atau naikkan interval ke 600–900s jika tanpa VM), serta turunkan resolusi/FPS VM. |

### Catatan
- `- Hyenavia Loader CGT.lua` adalah Thin Bootstrap auto-update (menarik Loader terbaru dari `core/loader.lua`), sehingga PC maupun Android cukup pasang sekali.
- Loader membutuhkan **Discord Key** gratis dari tombol **`Get Key`** di `#mochi-script` (tersimpan lokal di `loader_meta`, maks **3 UID** per akun Discord).
- Seluruh script berjalan langsung dari cloud (tanpa cache source lokal).
- Pengaturan akun (`cfg_*` / `wh_*`) tetap tersimpan aman secara lokal per akun.
- Folder `assets/` digunakan untuk gambar embed Discord Webhook.

---

## English

> [!IMPORTANT]
> **Do Your Own Research (DYOR):** Configuring and using each script is completely self-guided — please explore the options inside each script's UI on your own (**no 1-on-1 setup support provided**).

### PC Installation

**Option 1 — Via Mallow (Recommended)**
1. [Download Mallow](https://github.com/hyenavia/hyenavia-cgt/releases/latest/download/Mallow.exe) and open it.
2. Install `- Hyenavia Loader CGT.lua` into your `scripts/` folder **once** in 1 click directly from Mallow (auto-updates to the latest Loader on every run).
3. Open CreativeGrowtopia **v1.55+** → **Dev Menu > Executor**.
4. Select `- Hyenavia Loader CGT.lua` and click **Run/Execute**.
5. Pick the script you want and click **Launch Script**.

**Option 2 — Manual**
1. Download `- Hyenavia Loader CGT.lua` **once** from this repository (auto-updates to the latest Loader on every run; you can also copy-paste the Bootstrap snippet below directly into Executor like Android).
2. Place it inside CreativeGrowtopia's `scripts/` folder (next to `CreativeGrowtopia.exe`).
3. Open **Dev Menu > Executor**, select `- Hyenavia Loader CGT.lua`, and click **Run/Execute**.
4. Pick the script you want and click **Launch Script**.

### Android Installation (Copy-Paste Mini Bootstrap)

> [!WARNING]
> A `.lua` file is **not** an archive (`.zip`/`.rar`). Do not open or extract it in ZArchiver, or you will see **"Corrupt archive"** (*"Arsip rusak"*). You also **do not** need access to `Android/data/com.iprogramincpp.gtrecomp` (**"Access is denied"**) — use the **Mini Bootstrap** method below instead.

1. Copy the **Mini Bootstrap** snippet below:
   ```lua
   -- Hyenavia Loader Bootstrap (PC & Android - Auto-Update)
   if __hyenavia_boot then return end
   __hyenavia_boot = true
   if type(MakeRequest) ~= "function" or type(RunThread) ~= "function" then
     LogToConsole("`4[Hyenavia] Requires CGT v1.55+ (MakeRequest & RunThread).")
     return
   end
   LogToConsole("`9[Hyenavia] Loading latest Loader...")
   local r = MakeRequest("https://raw.githubusercontent.com/hyenavia/hyenavia-cgt/main/core/loader.lua", "GET", {}, "", 15000)
   if r and not r.error and r.status == 200 and type(r.content) == "string" and #r.content > 0 then
     if #r.content > 1048576 then
       LogToConsole("`4[Hyenavia] Loader exceeds 1 MiB limit.")
       return
     end
     local ok, err = RunThread(r.content, "Hyenavia Loader")
     if not ok then LogToConsole("`4[Hyenavia] Launch failed: " .. tostring(err)) end
   else
     LogToConsole("`4[Hyenavia] Download failed (status=" .. tostring(r and r.status or 0) .. ")")
   end
   ```
2. Open CreativeGrowtopia **v1.55+** → **Dev Menu > Executor**.
3. Tap **`+ Create New`** → **`Paste`**.
4. Tap **`Save As`** and name it `Hyenavia Loader.lua`.
5. Tap **`Run/Execute`** — the **Hyenavia Loader** window opens automatically. Choose a script and tap **Launch Script**.
6. Next time, just select `Hyenavia Loader.lua` in Executor and tap **`Run/Execute`** (it auto-fetches the latest Loader; no need to copy-paste again).

### Troubleshooting

| Issue | Cause & Fix |
|---|---|
| ZArchiver shows **"Corrupt archive"** / **"Arsip rusak"** | `.lua` files are not `.zip`/`.rar` archives. Do not open or extract them in ZArchiver; use the Mini Bootstrap method above. |
| `Android/data/com.iprogramincpp.gtrecomp` **"Access is denied"** | Android 11+ scoped storage restriction. No folder access is needed — paste the Mini Bootstrap directly in CGT Executor. |
| `MakeRequest` / `RunThread` / `Sha256` unavailable | Update CreativeGrowtopia to **v1.55+** (Lua 5.4). |
| `Discord Key Required` / `Invalid Key` / `Join Mamochi Server` / `UID Limit (3/3)` / `Enter a World First` | Click **`Get Key`** on the `#mochi-script` panel in the **Mamochi** Discord server and paste it once in the Loader (**Link Discord Key** — locks automatically once linked). Max **3 UIDs** per Discord account (ask staff to manage slots), stay in the **Mamochi** server, and enter a world before launching a script. |
| Android Bootstrap error `unexpected symbol near '`'` (```` ```lua ```` marker) | Delete the **first line** (\`\`\`lua) and **last line** (\`\`\`) if copied from Discord. The script must start with `-- Hyenavia Loader Bootstrap` and end with `end`. |
| CGT / VM crashes when Webhook is enabled (low-end Android / VM) | Status Webhook (Live PATCH) spawns periodic HTTPS worker threads. Leave **Status Webhook URL** empty and use **Event Webhook** only (or raise interval to 600–900s on non-VM), and lower VM resolution/FPS. |

### Notes
- `- Hyenavia Loader CGT.lua` is an auto-updating Thin Bootstrap (it fetches the latest Loader from `core/loader.lua`), so both PC and Android users only need to install it once.
- The Loader requires a free **Discord Key** from the **`Get Key`** button in `#mochi-script` (saved locally in `loader_meta`, max **3 UIDs** per Discord account).
- All scripts run directly from the cloud (no local source cache).
- Per-account settings (`cfg_*` / `wh_*`) remain stored locally per account.
- The `assets/` folder is used for Discord Webhook embed images.
