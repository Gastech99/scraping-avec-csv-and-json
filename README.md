# Email Scraper

Ce projet est un scraper d'emails développé en Ruby qui permet d'extraire des adresses email à partir de sources données et de les sauvegarder dans différents formats (CSV et JSON).

## Structure du Projet

```
.
├── app.rb              # Point d'entrée de l'application
├── Gemfile            # Gestion des dépendances
├── db/
│   ├── emails.csv     # Stockage des emails au format CSV
│   └── emails.json    # Stockage des emails au format JSON
├── lib/
│   └── app/
│       └── scrapper.rb # Logique principale du scraper
└── spec/              # Tests
    ├── scrapper_spec.rb
    └── spec_helper.rb
```

## Installation

1. Assurez-vous d'avoir Ruby installé sur votre système
2. Clonez ce dépôt
3. Installez les dépendances :

```bash
bundle install
```

## Utilisation

Pour lancer l'application :

```bash
ruby app.rb
```

## Tests

Les tests sont écrits avec RSpec. Pour les exécuter :

```bash
bundle exec rspec
```

## Formats de Sortie

Les emails scrapés sont sauvegardés dans deux formats :

- CSV : `db/emails.csv`
- JSON : `db/emails.json`

## Développement

Le code source principal se trouve dans `lib/app/scrapper.rb`. Les tests correspondants sont dans `spec/scrapper_spec.rb`.

## Contribution

Les contributions sont les bienvenues ! N'hésitez pas à :

1. Fork le projet
2. Créer une branche pour votre fonctionnalité
3. Faire vos modifications
4. Créer une pull request

