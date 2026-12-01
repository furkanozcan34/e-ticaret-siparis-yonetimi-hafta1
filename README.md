# 10. E-Ticaret Sipariş Yönetimi – Hafta 1

## Roller
- **Müşteri Temsilcisi:** Müşteri seçer/yönetir, sepet ve sipariş oluşturur.
- **Depo:** Stok kontrolü yapar, siparişi `Hazırlanıyor` -> `Kargoda` -> `Teslim Edildi` aşamalarına taşır.
- **Yönetici:** Ürün/kategori kataloğunu yönetir, raporları inceler.

## Akış
`Müşteri Seç -> Sepet -> Sipariş -> Kargo`

## Sınıf Diyagramı (İskelet)
- `Musteri` (Taban: `MusteriId`, `AdSoyad`, `Telefon`, `Eposta`, `Adres`, 2 `virtual` metot)
  - `BireyselMusteri` (`TcKimlikNo`)
  - `KurumsalMusteri` (`VergiNo`, `FirmaUnvani`)
    - `KurumsalVipMusteri` (`SozlesmeIndirimOrani`)
- `Urun`, `Siparis`, `SiparisKalemi`
