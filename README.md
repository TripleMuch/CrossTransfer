# CrossTransfer

[English](#english) | [Türkçe (TR)](#türkçe-tr)

Created By A.Kadir EKE  
contact e-mail: abdulkadireke06@gmail.com  
Instagram: [@a.kadirep](https://www.instagram.com/a.kadirep/)  
LinkedIn: [kadir-eke](https://www.linkedin.com/in/kadir-eke/)

## English

Transfer files between a Windows laptop and an iPad (or Android phone) over your local network.

At startup, press `2` to use the program in English.

### Files
- `Baslat.bat`: starts the program.
- `CrossTransfer.ps1`: the main script. Keep it in the same folder as `Baslat.bat`.

### First-time setup
1. Download the project (**Code > Download ZIP**) and extract it to a permanent folder.
2. Double-click `Baslat.bat` and approve the administrator prompt.
3. Choose a password of at least 8 characters. It belongs to the local account `ipadaktarim`.
4. On the iPad: **Files > ... > Connect to Server**. Enter the `smb://...local` address shown on screen, choose **Registered User**, then enter `ipadaktarim` and your password.

### Daily use
1. Connect both devices to the same network.
2. Run `Baslat.bat` and choose a language, and wait for `SHARING IS ON`.
3. On the iPad, tap the server and open the `iPad` folder.
4. Transfer files through `C:\CrossTransfer`.
5. When finished, press **ENTER** in the program window.

Pressing ENTER stops sharing and does not delete your files. If you close the window with X, sharing stays on; run the program again and press ENTER.

### Android (Xiaomi)
Use a file manager with SMB support (e.g. CX File Explorer, Solid Explorer). Server: the IP address shown on screen, port: 445, user: `ipadaktarim`, share name: `iPad`.

### Networks
- **Home network:** connect using the `.local` address.
- **Phone hotspot:** both the iPad and the laptop must be connected to the phone.
- **Laptop hotspot:** if `.local` does not work, try `smb://192.168.137.1` (the usual address).

### Troubleshooting
- **Window closes immediately:** you may be running it without extracting the ZIP.
- **Program seems stuck:** click the window and press ESC.
- **iPad cannot connect:** try the IP address shown on screen.
- **"Read Only":** make sure you are inside the `iPad` folder and signed in as `ipadaktarim`, then eject the server and reconnect.
- **"ERROR:":** note the full message.

### Security
Do not run it on shared networks (cafés, schools, hotels). Do not share your password.

> Note: the script requires administrator rights and creates a local user account, an SMB share and firewall rules. Review it before running. Use at your own risk.

---

## Türkçe (TR)

Windows laptop ile iPad (veya Android telefon) arasında yerel ağ üzerinden dosya aktarın.

### Dosyalar
- `Baslat.bat`: programı başlatır.
- `CrossTransfer.ps1`: asıl script. `Baslat.bat` ile aynı klasörde durmalıdır.

### İlk kurulum
1. Projeyi indirin (**Code > Download ZIP**) ve kalıcı bir klasöre çıkartın.
2. `Baslat.bat` dosyasına çift tıklayın, yönetici iznini onaylayın ve dili seçin.
3. En az 8 karakterlik bir şifre belirleyin. Bu şifre `ipadaktarim` adlı yerel hesaba aittir.
4. iPad'de: **Dosyalar > ... > Sunucuya Bağlan**. Ekranda yazan `smb://...local` adresini girin, **Kayıtlı Kullanıcı** seçin, `ipadaktarim` ve şifrenizi yazın.

### Günlük kullanım
1. İki cihazı aynı ağa bağlayın.
2. `Baslat.bat` dosyasını çalıştırın, dili seçin ve `PAYLASIM ACIK` yazısını bekleyin.
3. iPad'de sunucuya dokunun ve `iPad` klasörünü açın.
4. Dosyaları `C:\CrossTransfer` klasörü üzerinden aktarın.
5. Bitince program penceresinde **ENTER**'a basın.

ENTER paylaşımı kapatır, dosyalarınız silinmez. Pencereyi X ile kapatırsanız paylaşım açık kalır; programı tekrar çalıştırıp ENTER'a basın.

### Android (Xiaomi)
SMB destekleyen bir dosya yöneticisi kullanın (ör. CX Dosya Gezgini, Solid Explorer). Sunucu: ekrandaki IP adresi, port: 445, kullanıcı: `ipadaktarim`, paylaşım adı: `iPad`.

### Ağlar
- **Ev ağı:** `.local` adresi ile bağlanın.
- **Telefon hotspot:** iPad ve laptop telefona bağlı olmalıdır.
- **Laptop hotspot:** `.local` çalışmazsa `smb://192.168.137.1` adresini deneyin (genellikle budur).

### Sorun giderme
- **Pencere hemen kapanıyor:** zip'i çıkartmadan çalıştırmış olabilirsiniz.
- **Program bekliyor:** pencereye tıklayıp ESC tuşuna basın.
- **iPad bağlanamıyor:** ekranda listelenen IP adresini deneyin.
- **"Salt okunur":** `iPad` klasörünün içinde olduğunuzu ve `ipadaktarim` ile bağlandığınızı kontrol edin, sunucuyu çıkarıp yeniden bağlanın.
- **"HATA:" yazısı:** mesajın tamamını not edin.

### Güvenlik
Kafe, okul, otel gibi ortak ağlarda çalıştırmayın. Şifrenizi paylaşmayın.

> Not: Script yönetici izni ister; yerel bir kullanıcı hesabı, SMB paylaşımı ve güvenlik duvarı kuralları oluşturur. Çalıştırmadan önce inceleyin. Sorumluluk kullanıcıya aittir.
