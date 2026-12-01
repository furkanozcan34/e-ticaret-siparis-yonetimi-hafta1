CREATE DATABASE ETicaretSiparisDB;
GO
USE ETicaretSiparisDB;
GO

CREATE TABLE Kategoriler (
    KategoriId INT IDENTITY(1,1) PRIMARY KEY,
    KategoriAd NVARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Musteriler (
    MusteriId INT IDENTITY(1,1) PRIMARY KEY,
    MusteriTipi NVARCHAR(20) NOT NULL CHECK (MusteriTipi IN (N'Bireysel', N'Kurumsal', N'KurumsalVIP')),
    AdSoyad NVARCHAR(150) NOT NULL,
    Telefon NVARCHAR(20) NOT NULL,
    Eposta NVARCHAR(150) NOT NULL,
    Adres NVARCHAR(300) NOT NULL,
    TcKimlikNo CHAR(11) NULL,
    VergiNo VARCHAR(20) NULL,
    FirmaUnvani NVARCHAR(150) NULL,
    CONSTRAINT CK_Musteri_KimlikVergi CHECK (
        (MusteriTipi = N'Bireysel' AND TcKimlikNo IS NOT NULL AND VergiNo IS NULL) OR
        (MusteriTipi IN (N'Kurumsal', N'KurumsalVIP') AND VergiNo IS NOT NULL AND TcKimlikNo IS NULL)
    )
);

CREATE TABLE Urunler (
    UrunId INT IDENTITY(1,1) PRIMARY KEY,
    KategoriId INT NOT NULL,
    Ad NVARCHAR(150) NOT NULL,
    Fiyat DECIMAL(18,2) NOT NULL CHECK (Fiyat >= 0),
    StokAdedi INT NOT NULL CHECK (StokAdedi >= 0),
    CONSTRAINT FK_Urunler_Kategoriler FOREIGN KEY (KategoriId) REFERENCES Kategoriler(KategoriId)
);

CREATE TABLE Siparisler (
    SiparisId INT IDENTITY(1,1) PRIMARY KEY,
    MusteriId INT NOT NULL,
    SiparisTarihi DATETIME NOT NULL DEFAULT GETDATE(),
    Durum NVARCHAR(30) NOT NULL DEFAULT N'Hazırlanıyor'
        CHECK (Durum IN (N'Hazırlanıyor', N'Kargoda', N'Teslim Edildi', N'İptal')),
    ToplamTutar DECIMAL(18,2) NOT NULL DEFAULT 0,
    CONSTRAINT FK_Siparisler_Musteriler FOREIGN KEY (MusteriId) REFERENCES Musteriler(MusteriId)
);

CREATE TABLE SiparisKalemleri (
    SiparisKalemiId INT IDENTITY(1,1) PRIMARY KEY,
    SiparisId INT NOT NULL,
    UrunId INT NOT NULL,
    Adet INT NOT NULL CHECK (Adet > 0),
    BirimFiyat DECIMAL(18,2) NOT NULL CHECK (BirimFiyat >= 0),
    CONSTRAINT FK_SiparisKalemleri_Siparisler FOREIGN KEY (SiparisId) REFERENCES Siparisler(SiparisId) ON DELETE CASCADE,
    CONSTRAINT FK_SiparisKalemleri_Urunler FOREIGN KEY (UrunId) REFERENCES Urunler(UrunId)
);
GO

INSERT INTO Kategoriler (KategoriAd) VALUES
(N'Elektronik'), (N'Ofis ve Kırtasiye'), (N'Ev ve Yaşam'), (N'Aksesuar');

INSERT INTO Musteriler (MusteriTipi, AdSoyad, Telefon, Eposta, Adres, TcKimlikNo, VergiNo, FirmaUnvani) VALUES
(N'Bireysel', N'Ahmet Yılmaz', N'05321112233', N'ahmet.yilmaz@mail.com', N'Kadıköy / İstanbul', '12345678901', NULL, NULL),
(N'Bireysel', N'Elif Kaya', N'05332223344', N'elif.kaya@mail.com', N'Çankaya / Ankara', '23456789012', NULL, NULL),
(N'Bireysel', N'Mert Demir', N'05343334455', N'mert.demir@mail.com', N'Konak / İzmir', '34567890123', NULL, NULL),
(N'Kurumsal', N'Bora Aydın', N'02124445566', N'satinalma@anadoluyazilim.com', N'Şişli / İstanbul', NULL, '1020304050', N'Anadolu Yazılım A.Ş.'),
(N'Kurumsal', N'Zeynep Arslan', N'03125556677', N'tedarik@baskentlojistik.com', N'Yenimahalle / Ankara', NULL, '2030405060', N'Başkent Lojistik Ltd. Şti.'),
(N'KurumsalVIP', N'Hakan Çelik', N'02326667788', N'ofis@egemimarlik.com', N'Bornova / İzmir', NULL, '3040506070', N'Ege Mimarlık ve Mühendislik A.Ş.');

INSERT INTO Urunler (KategoriId, Ad, Fiyat, StokAdedi) VALUES
(1, N'Kablosuz Mouse', 450.00, 40), (1, N'Mekanik Klavye', 1650.00, 25),
(1, N'27 İnç Monitör', 7400.00, 12), (1, N'USB-C Hub', 890.00, 30),
(1, N'Web Kamera 1080p', 1200.00, 18), (1, N'Taşınabilir SSD 1TB', 3200.00, 20),
(2, N'A4 Fotokopi Kağıdı (5 Paket)', 620.00, 60), (2, N'Tükenmez Kalem Seti (12li)', 180.00, 100),
(2, N'Masaüstü Ajanda', 240.00, 50), (2, N'Zımba Makinesi', 210.00, 35),
(2, N'Dosya Klasörü (10lu)', 340.00, 45), (3, N'Ergonomik Çalışma Lambası', 950.00, 22),
(3, N'Termos 1L', 780.00, 28), (3, N'Masa Düzenleyici Organizer', 310.00, 40),
(3, N'Hava Nemlendirici', 1150.00, 15), (4, N'Laptop Sırt Çantası', 1350.00, 24),
(4, N'Kulak Üstü Kulaklık', 2100.00, 16), (4, N'Mousepad XL', 290.00, 55),
(4, N'Şarj Adaptörü 65W', 720.00, 35), (4, N'HDMI Kablo 2m', 195.00, 70);
