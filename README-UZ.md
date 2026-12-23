# MirrorX — iPhone ekranini Windows'da ko'rish

MirrorX — Windows 10/11 x64 uchun o'zbekcha tezkor ishga tushirgich. AirPlay qabul qilish dvijoki sifatida ochiq kodli **UxPlay Desktop** ishlatiladi. MirrorX o'zi AirPlay protokolini qayta yozmaydi va UxPlay Desktop'ning muallifi emas.

## Ishga tushirish

1. `MirrorX.zip` faylini kompyuterga yuklab, papkaga chiqaring.
2. `Start-MirrorX.bat` faylini ikki marta bosing.
3. Birinchi ishga tushirishda **Qabul qiluvchini o'rnatish** tugmasini bosing. MirrorX UxPlay Desktop'ning rasmiy GitHub Release sahifasidan Windows x64 o'rnatuvchisini yuklaydi va o'rnatishdan oldin SHA-256 xeshini tekshiradi.
4. Windows ruxsat so'rasa, rasmiy o'rnatish oynasini tasdiqlang.
5. UxPlay Desktop ochilgach, uning ichida **Start AirPlay Server** tugmasini bosing.
6. Ravonlik uchun UxPlay Desktop sozlamalaridan **Low Latency & Gaming** profilini tanlang.
7. iPhone 7'da ekranning pastidan yuqoriga suring, **Повтор экрана** ni bosing va **UxPlay Windows** qurilmasini tanlang.

## Yaxshi ishlashi uchun

- iPhone va kompyuter bir xil mahalliy tarmoqda bo'lsin.
- Iloji bo'lsa, kompyuterni routerga Ethernet kabel bilan, iPhone'ni shu routerning 5 GHz Wi-Fi tarmog'iga ulang.
- Routerda `AP isolation` yoki `Client isolation` yoqilmagan bo'lsin.
- Fon rejimida katta fayl yuklab olish va boshqa og'ir tarmoq ishlarini vaqtincha to'xtatish yordam berishi mumkin.

AirPlay simsiz protokol bo'lgani uchun mutlaqo nol kechikish yoki hech qachon qotmaslikni kafolatlab bo'lmaydi. Natija Wi-Fi sifati, router, kompyuterning GPU/CPU imkoniyatlari va iPhone'dagi uzatish sozlamalariga bog'liq. MirrorX USB orqali iPhone ekranini uzatmaydi.

## Fayllar

- `MirrorX.ps1` — MirrorX oynasi va ishlash logikasi.
- `Start-MirrorX.bat` — Windows PowerShell'ni STA rejimida ishga tushiradi.

## Litsenziya va manba

MirrorX launcher kodi MIT litsenziyasi ostida taqdim etiladi.

AirPlay qabul qiluvchi dvijok: [UxPlay Desktop](https://github.com/jorjanion/uxplay-desktop), GPL-3.0. Dastur muallifi va litsenziya shartlari asl loyihaning sahifasida ko'rsatilgan. MirrorX uni alohida rasmiy installer orqali o'rnatadi; upstream dastur fayllari o'zgartirilmaydi.

## Tasvir sakrasa: yengil rejim

Agar AirPlay tasviri va ovozi birga uzilib qolsa, avval quyidagi rejimni sinab ko'ring:

1. UxPlay Desktop va MirrorX'ni yoping.
2. Repozitoriyadagi `Enable-Smooth-Mode.bat` faylini ishga tushiring.
3. Skript UxPlay sozlamalarining zaxira nusxasini yaratadi va quyidagilarni qo'llaydi:
   - 1280×720 ruxsat;
   - maksimal 30 FPS;
   - H.265 o'chirilgan;
   - D3D11 video chiqishi saqlanadi;
   - ovoz yoqilgan qoladi.
4. UxPlay Desktop qayta ochilgach, `Start AirPlay Server` tugmasini bosing va iPhone'dan qayta ulang.
5. Skript Wi-Fi ma'lumotlari va routerga ping/packet loss natijasini ham ko'rsatadi.

**Nega?** UxPlay Desktop'ning `High Quality Cinema` profili manba kodida 3840×2160, 60 FPS va H.265'ni so'raydi. Bu ayrim kompyuter va Wi-Fi tarmoqlariga og'irlik qilishi mumkin. Yengil rejim esa tasvir sifatini pasaytirib, dekodlash va tarmoq yukini kamaytirishga urinadi.

Asl sozlamalarga qaytish uchun `Restore-Original-Settings.bat` faylini ishga tushiring. Har ikkala skript ham avval UxPlay Desktop'ni yopishni so'raydi.

Bu o'zgarish mutlaqo uzilmaslikni kafolatlamaydi. Agar audio ham tasvir bilan birga uzilsa, routerga ping yo'qolishi, Wi-Fi signal va band kanal ham muhim bo'lishi mumkin. Eng yaxshi holatda kompyuterni routerga Ethernet kabel bilan, iPhone'ni esa shu routerning 5 GHz Wi-Fi tarmog'iga ulang.
