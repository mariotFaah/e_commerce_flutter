# Maison Moderne

Maison Moderne is a Flutter e-commerce app built with Riverpod. It presents a curated homewares catalog with product detail, search, category filtering, sorting, favorites, shopping cart quantity management, and a mock customer profile.

## Run

```bash
flutter pub get
flutter run
```

Product data is mocked asynchronously by `ProductRepository`; product images use Unsplash URLs. Favorites are persisted with `shared_preferences`.

The project is intentionally self-contained: no backend or API key is required. Replace `ProductRepository` with an HTTP implementation when connecting a real catalog.

## Architecture

- `lib/models`: immutable domain objects (`Product`, `CartLine`).
- `lib/data`: repository and data access.
- `lib/providers`: all application state and business logic.
- `lib/screens`: catalog, detail, favorites, cart, and profile views.

Widgets render provider state and dispatch actions; business logic stays in the providers and repository layers.

The UI handles loading, error, empty, and success states from the asynchronous catalog. `CartNotifier` owns cart invariants (one line per product, quantity removal at zero), while `FavoritesNotifier` owns local persistence.

## Providers

The app uses Riverpod exclusively for state management:

1. `productRepositoryProvider` exposes the repository.
2. `productsProvider` is a `FutureProvider` for async product loading.
3. `filteredProductsProvider` derives search, category, and sort results with `AsyncValue`.
4. `searchQueryProvider` stores the search query.
5. `selectedCategoryProvider` stores the active category.
6. `sortOptionProvider` stores the sorting mode.
7. `cartProvider` is a `StateNotifierProvider` for cart operations.
8. `favoritesProvider` is a persisted `StateNotifierProvider`.
9. `categoriesProvider` exposes catalog filters.
10. `profileProvider` exposes mock profile data.

## Tests

`test/ecommerce_test.dart` covers repository loading, cart quantities, subtotal calculation, item removal, and derived filtering.

```bash
flutter test
```

## Screenshots

### Main catalog

![Main catalog](images/catalogue_principal.png)

### Main navigation pages

![Main application pages](images/principal_pages.png)

### Search, filtering, and sorting

![Search and filtering](images/recherche_filtrage.png)

### Product details

![Product details](images/detail_produit.png)

### Favorites

![Favorites](images/favoris.png)

### Shopping cart

![Shopping cart](images/panier.png)

### User profile

![User profile](images/profile.png)

## Certification checklist

- Product catalog with list, search, category filter, sort, and detail view.
- Shopping cart with add, remove, quantity controls, subtotal, and reactive badge.
- Favorites persisted locally across application restarts.
- Mock profile screen with orders, points, and account navigation entries.
- Riverpod-only state management with more than five providers.
- Layered code under `lib/models`, `lib/data`, `lib/providers`, and `lib/screens`.
- Automated CI runs formatting, static analysis, and tests for every pull request.
