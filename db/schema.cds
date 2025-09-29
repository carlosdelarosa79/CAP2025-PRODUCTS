namespace com.logali;

using {
    cuid,
    managed
} from '@sap/cds/common';


type Address {
    Street     : String;
    City       : String;
    State      : String(2);
    PostalCode : String(5);
    Country    : String(3);
};

type Dec : Decimal(16, 2);

entity Products : cuid, managed {
    Name             : String not null;
    Description      : localized String;
    ImageUrl         : String;
    ReleaseDate      : DateTime default $now;
    DiscontinuedDate : DateTime;
    Price            : Decimal(16, 2);
    Height           : type of Price; //Decimal(16, 2);
    Width            : Decimal(16, 2);
    Depth            : Decimal(16, 2);
    Quantity         : Decimal(16, 2);
    Supplier         : Association to Suppliers;
    UnitOfMeasure    : Association to UnitOfMeasures;
    Currency         : Association to Currencies;
    DimensionsUnit   : Association to DimensionsUnits;
    Categorie        : Association to Categories;
    SalesData        : Association to many SalesData
                           on SalesData.Product = $self;
    Reviews          : Association to many ProductReviews
                           on Reviews.Product = $self;

};

entity Orders : cuid {
    Date     : Date;
    Customer : String;
    Item     : Composition of many OrderItems
                   on Item.Order = $self;
};


entity OrderItems : cuid {
    Order    : Association to Orders;
    Product  : Association to Products;
    Quantity : Integer;
};


entity Suppliers : cuid, managed {
    Name    : type of Products : Name; //String..
    Address : Address;
    Email   : String;
    Phone   : String;
    Fax     : String;
    Product : Association to many Products
                  on Product.Supplier = $self;
};


entity Categories : cuid {
    Name : localized String;
};


entity StockAvailability : cuid {
    Description : localized String;
    Product     : Association to Products;
};


entity Currencies : cuid {
    Description : localized String;
};


entity UnitOfMeasures : cuid {
    Description : localized String;
};


entity DimensionsUnits : cuid {
    Description : localized String;
};


entity Months : cuid {
    Description      : localized String;
    ShortDescription : localized String(3);
};


entity ProductReviews : cuid, managed {
    Name    : String;
    Rating  : Integer;
    Comment : String;
    Product : Association to Products;
};


entity SalesData : cuid, managed {
    DeliveryDate  : DateTime;
    Revenue       : Decimal(16, 2);
    Product       : Association to Products;
    Currency      : Association to Currencies;
    DeliveryMonth : Association to Months;
};
