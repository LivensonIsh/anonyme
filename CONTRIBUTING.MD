# 🤝 Contribuer à Anonyme

Merci de votre intérêt pour **Anonyme**, un framework CLI dédié au pentest professionnel en mode anonymisé. Ce guide décrit comment contribuer efficacement tout en respectant les standards techniques et éthiques du projet.

---

## 🧱 Types de contributions acceptées

- 📦 Nouveaux modules pentest (ex: `enum_ssl.sh`, `scan_ports.sh`)
- 🧪 Améliorations des scripts existants (optimisation, sécurité)
- 🎨 Améliorations UI/UX CLI (branding, layout, interactivité)
- 🛠️ Scripts utilitaires (ex: détection de sandbox, vérification réseau)
- 📚 Documentation (corrections, ajouts, traductions)
- 🔐 Corrections de vulnérabilités ou suggestions de durcissement

---

## 🧠 Standards techniques

- Tous les scripts doivent être en **Bash pur** ou **Python minimal**, sans dépendances graphiques.
- Respecter la structure modulaire du projet (`core/`, `modules/`, `utils/`, etc.).
- Utiliser des noms de fonctions clairs, sans abréviations obscures.
- Inclure des commentaires explicites pour chaque étape critique.
- Éviter toute persistance non contrôlée (logs, fichiers temporaires).

---

## 🧪 Tests et validation

Avant toute PR :

- Vérifiez que le script fonctionne en environnement rootless (VM, container).
- Testez les interactions avec `launcher.sh` si applicable.
- Utilisez `utils/env_check.sh` pour valider les dépendances.

---

## 🧼 Style et lisibilité

- Respecter la palette CLI définie dans `layout/colors.sh`.
- Utiliser des messages clairs, sans jargon inutile.
- Préserver la cohérence visuelle du menu et des headers ASCII.

---

## ⚖️ Éthique et sécurité

- Toute contribution doit respecter la [SECURITY_POLICY.md](SECURITY_POLICY.md).
- Les modules doivent être audités avant intégration.

---

## 📬 Soumettre une contribution

1. Forkez le repo
2. Créez une branche descriptive (`feature/scan_ssl`)
3. Commitez avec des messages clairs
4. Ouvrez une Pull Request avec :
   - Description technique
   - Contexte d’usage
   - Dépendances éventuelles

---

## 🧭 Licence

En contribuant, vous acceptez que votre code soit publié sous licence MIT et intégré au projet **Anonyme**.

> “Construire dans l’ombre, mais avec rigueur.”