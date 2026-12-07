# Online Retail Sales Analysis (SQL)

1M+ sətirlik onlayn pərakəndə satış datasının PostgreSQL ilə analizi.

**Data:** [UCI Online Retail II](https://archive.ics.uci.edu/dataset/502/online+retail+ii) (2009–2011)

## Biznes sualları
- Gəlir aylar üzrə necə dəyişir?
- Hansı məhsullar gəlirin əsas hissəsini verir?
- Müştərilər hansı seqmentlərə bölünür və hər seqmentin dəyəri nədir?

## Data təmizlənməsi
1,067,371 sətirdən 25,000+ ləğv edilmiş və səhv qeyd (mənfi miqdar, sıfır qiymət) çıxarıldı.

## Əsas tapıntılar
- **Mövsümilik:** gəlir sentyabr–noyabrda pikə çatır, yanvarda ~45% azalır.
- **Pareto:** 5,387 məhsuldan 1,175-i (22%) gəlirin 80%-ini verir.
- **VIP müştərilər:** müştərilərin 10.4%-i gəlirin 60.6%-ini təmin edir.

## Tövsiyələr
- Ehtiyat və marketinq büdcəsini payız aylarına yönəltmək.
- Əsas gəlir gətirən 22% məhsula fokuslanmaq.
- VIP müştərilər üçün loyallıq proqramı tətbiq etmək.

## İstifadə olunan SQL texnikaları
CTE, window funksiyaları (LAG, SUM OVER, PARTITION BY), CASE, view-lar

## Növbəti mərhələlər
- [ ] Excel: Pivot Table və dinamik funksiyalar
- [ ] Power BI: interaktiv dashboard# online-retail-sql-analysis
