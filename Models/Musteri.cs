using System;
using System.Collections.Generic;

namespace ETicaretSiparisYonetimi.Models
{
    public abstract class Musteri
    {
        public int MusteriId { get; set; }
        public string AdSoyad { get; set; }
        public string Telefon { get; set; }
        public string Eposta { get; set; }
        public string Adres { get; set; }

        public virtual decimal IndirimOraniAl() => 0m;

        public virtual decimal KargoUcretiHesapla(decimal araToplam) => 50m;
    }

    public class BireyselMusteri : Musteri
    {
        public string TcKimlikNo { get; set; }
    }

    public class KurumsalMusteri : Musteri
    {
        public string VergiNo { get; set; }
        public string FirmaUnvani { get; set; }
    }

    public class KurumsalVipMusteri : KurumsalMusteri
    {
        public decimal SozlesmeIndirimOrani { get; set; }
    }

    public class Urun
    {
        public int UrunId { get; set; }
        public int KategoriId { get; set; }
        public string Ad { get; set; }
        public decimal Fiyat { get; set; }
        public int StokAdedi { get; set; }
    }

    public class SiparisKalemi
    {
        public int SiparisKalemiId { get; set; }
        public int SiparisId { get; set; }
        public int UrunId { get; set; }
        public int Adet { get; set; }
        public decimal BirimFiyat { get; set; }
    }

    public class Siparis
    {
        public int SiparisId { get; set; }
        public int MusteriId { get; set; }
        public DateTime SiparisTarihi { get; set; }
        public string Durum { get; set; }
        public decimal ToplamTutar { get; set; }
        public List<SiparisKalemi> Kalemler { get; set; } = new List<SiparisKalemi>();
    }
}
