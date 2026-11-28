# Aylık Satış Raporu: SQL Server

Satışları aylara göre özetleyen SQL Server saklı yordamı, örnek sorgu ve örnek veri.

## Depodaki dosyalar

| Dosya | İçerik |
| --- | --- |
| `sample_data.sql` | `Sales` tablosu için 50 örnek kayıt |
| `Create_Procedure_GetMonthlySalesReport.sql` | `GetMonthlySalesReport` saklı yordamı |
| `Monthly_Sales_Report.sql` | Saklı yordamı çalıştıran örnek sorgu |

## Rapor neyi gösterir?

Seçilen tarih aralığındaki her ay için:

- `TotalOrders`: kayıt sayısı
- `TotalRevenue`: `Quantity × UnitPrice` toplamı
- `AvgOrderValue`: kayıt başına ortalama tutar

## Çalıştırma

1. Bir SQL Server test veritabanında `Sales` tablosunu oluşturun. Betikler `ProductName`, `Category`, `Quantity`, `UnitPrice` ve `SaleDate` sütunlarını bekler. Tabloyu oluşturan betik depoda yoktur.
2. `sample_data.sql` dosyasını çalıştırın.
3. `Create_Procedure_GetMonthlySalesReport.sql` dosyasını çalıştırın.
4. `Monthly_Sales_Report.sql` dosyasını çalıştırın. Örnek sorgu şöyledir:

```sql
EXEC GetMonthlySalesReport '2025-01-01', '2025-06-30';
```

## Sınırlar

- Excel panosu ve ekran görüntüsü depoda yer almaz. Sorgu sonucu Excel, Power BI veya başka bir raporlama aracına aktarılabilir.
- Her satır bir sipariş sayılır. Bir sipariş birden fazla satırdan oluşuyorsa `TotalOrders` ve `AvgOrderValue` gerçek sipariş değerlerini göstermez.
- İade, indirim, vergi ve para birimi hesaba katılmaz.
- `SaleDate` saat bilgisi içeriyorsa `BETWEEN`, bitiş gününün gece yarısından sonraki kayıtlarını dışarıda bırakabilir.
