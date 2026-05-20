namespace com.sap.learning;
using {cuid, managed, sap.common.CodeList, Currency, Country} from '@sap/cds/common';

entity Books : cuid, managed{
    key ID          : UUID;
        title       : localized String(255) @mandatory;
        author      : Association to Authors;
        genre       : Genre;
        publCountry : Country;
        stock       : NoOfBooks default 0;
        price       : Price;
        isHardcover : Boolean;
}



type Genre     : Integer enum {
    fiction     = 1;
    non_fiction = 2;
}

type NoOfBooks : Integer;

type Price {
    amount   : Decimal;
    currency : Currency;
}


entity Authors : cuid, managed{
        name        : String(100);
        dateOfBirth : Date;
        dateOfDeath : Date;
        epoch       : Association to Epoch;
        books       : Association to many Books
                          on books.author = $self;
}

entity Epoch: CodeList{
    key ID : String(10);
}
annotate Books with {
    modifiedAt @odata.etag;
};

annotate Authors with {
    modifiedAt @odata.etag;
};
