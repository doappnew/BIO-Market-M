# BioMarket

Marketplace agricole de Côte d'Ivoire payée en Pi (SDK et Platform API officiels) : produits vivriers, produits biologiques, engrais biologiques et machines agricoles (vente et location), avec une Esplanade marketing en première page.

## Mise en service
1. **Supabase** : créer un projet, puis exécuter dans l'éditeur SQL, dans cet ordre :
   `schema.sql`, `migration-vivriers.sql`, `migration-notifications.sql`, `migration-biomarket.sql`, `migration-esplanade.sql`.
2. **Render** : service web relié à ce dépôt. Variables à saisir soi-même : `SUPABASE_URL`, `SUPABASE_SERVICE_KEY` (ou `SUPABASE_SERVICE_ROLE_KEY`), `PI_API_KEY`, `PI_VALIDATION_KEY`, `ADMIN_PI_USERNAME` (nom Pi en minuscules). `JWT_SECRET` est généré automatiquement.
3. **Pi Developer Portal** : adresse de l'application = URL Render, validation du domaine (`/validation-key.txt`), portefeuille de l'application.
4. Se connecter avec le compte administrateur, créer les boutiques et publier les produits avec leurs vrais prix.

Le catalogue n'est pas pré-rempli : les prix sont fixés par l'administrateur et les vendeurs. Les rayons et catégories existent dès l'installation.

## Sécurité
Les prix, stocks et estimations de location sont décidés côté serveur ; les clés ne sont jamais côté navigateur ; le rôle est relu en base à chaque appel. Tests : `cd server && npm test`.
