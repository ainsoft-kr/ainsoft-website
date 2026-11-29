import '/modules/products/data/products_content.dart';

class ProductsViewModel {
  List<ProductItemData> get products => ProductsContent.products;

  List<ProductAdoptionModeData> get adoptionModes =>
      ProductsContent.adoptionModes;

  List<ProductTechSpecData> get techSpecs => ProductsContent.techSpecs;

  List<ProductRepoLinkData> get repositories => ProductsContent.repositories;
}
