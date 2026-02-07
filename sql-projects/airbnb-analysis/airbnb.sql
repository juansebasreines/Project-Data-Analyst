Select * 
from PortfolioProject..calendar
order by 1

-- Mirando los factores principales 
select listing_id, date, available, price
from PortfolioProject..calendar

-- Limpiar la columna price
alter table PortfolioProject..calendar
add price_clear MONEY

update PortfolioProject..calendar
set price_clear = cast(replace(price, '$','') as MONEY)

-- Verificar la columna price limpia
select price, price_clear
from PortfolioProject..calendar

-- Precio promedio de disponibilidad por usuario
select listing_id, AVG(CAST(available AS DECIMAL(5,2))) as disponibilidad_prom, AVG(price_clear) as precio_prom
from PortfolioProject..calendar
group by listing_id
having AVG(CAST(available AS DECIMAL(5,2)))> 0
order by 1

select listing_id, available
from PortfolioProject..calendar
where listing_id = 6606