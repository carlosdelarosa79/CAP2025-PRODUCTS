using {com.logali as logali} from '../db/schema';


// aca expongo el servicio (CatalogService) para verlo en el puerto por la ventana del navegador


service CatalogService {
    entity Products          as projection on logali.Products;
    entity Suppliers         as projection on logali.Suppliers;
    entity Categories        as projection on logali.Categories;
    entity StockAvailability as projection on logali.StockAvailability;
    entity Currencies        as projection on logali.Currencies;
    entity UnitOfMeasures    as projection on logali.UnitOfMeasures;
    entity DimensionsUnits   as projection on logali.DimensionsUnits;
    entity Months            as projection on logali.Months;
    entity ProductReviews    as projection on logali.ProductReviews;
    entity SalesData         as projection on logali.SalesData;
    entity Orders            as projection on logali.Orders;
    entity OrderItems        as projection on logali.OrderItems;
}
