# Server Stats Analysis Script 

Linux sunucularının anlık performans istatistiklerini analiz eden ve raporlayan hafif bir Bash betiğidir.

##  Özet Çıktı Görüntüsü

    === SUNUCU PERFORMANS ANALİZİ ===
    Toplam CPU Kullanımı: %6.2
    -----------------------------------------
    BELLEK KULLANIMI: Toplam: 943 MB | Kullanılan: 301 MB | Yüzde: 31.92%
    DİSK KULLANIMI:   Toplam: 3.9G | Kullanılan 2.5G | Yüzde: 64.00%
    -----------------------------------------
    EN ÇOK CPU TÜKETEN 5 İŞLEM:
    KULLANIM PID KOMUT
     0.0    2000 sshd-session
     0.0     884 multipathd
    -----------------------------------------
    ÇALIŞMA SÜRESİ:
    Açılma Zamanı: 21:29:11 up 2:57 | Son 1 Dk: 0.00 | Son 5 Dk: 0.00

##  Kurulum ve Çalıştırma

Dosyayı sunucunuza yükledikten sonra şu komutları çalıştırmanız yeterlidir:

    chmod +x server-stats.sh
    ./server-stats.sh

##  Kazanımlar

Bu proje ile Linux sistem kaynaklarının takibi, `awk` ile metin işleme (parsing), `ps` ile süreç yönetimi ve dinamik veri filtreleme pratikleri uygulanmıştır.

[https://github.com/aziz-mevlana/server-performance-stats](https://roadmap.sh/projects/server-stats)
