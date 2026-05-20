const cds = require('@sap/cds')

class CatalogService extends cds.ApplicationService {
    init() {
        const {Books} = this.entities;
        this.after('READ', Books, this.grantDiscount);
        return super.init();
    }

    grantDiscount(books){
        for (let book of books) {
            if(book.stock > 200){
                book.title += ' -- 11% discount';
            }
        }
    }

}

module.exports = CatalogService;