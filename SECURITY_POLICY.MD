# 🔐 Politique de Sécurité – Projet Anonyme

## 📌 Objectif

Le projet **Anonyme** est conçu pour fournir un environnement de pentest professionnel, scriptable et anonymisé. Il vise à renforcer la sécurité opérationnelle des testeurs tout en respectant les normes éthiques et légales en vigueur.

---

## ✅ Principes de sécurité

- **Isolation complète** : Tous les modules sont conçus pour fonctionner dans des environnements cloisonnés (VM, containers, sandbox).
- **Aucune persistance non contrôlée** : Les logs, historiques et artefacts sont purgés automatiquement ou sur demande.
- **Spoofing contrôlé** : Les fonctions de spoofing (MAC, UA, DNS) sont limitées à des usages légitimes et documentés.
- **Pas de collecte de données** : Le framework ne collecte, ne transmet ni ne stocke aucune donnée utilisateur ou cible.
- **Modularité transparente** : Chaque script peut être audité indépendamment, sans dépendances obscures.

---

## ⚠️ Responsabilité de l’utilisateur

L’utilisateur de **Anonyme** s’engage à :

- Utiliser le framework uniquement dans des contextes autorisés (tests internes, labos, engagements légaux).
- Ne pas l’employer pour des activités malveillantes, non consenties ou illégales.
- Auditer les modules avant usage en environnement sensible.
- Respecter les lois locales et internationales en matière de cybersécurité.

---

## 🧪 Sécurité du code

- Tous les scripts sont bash/pure CLI, sans dépendances binaires obscures.
- Les configurations réseau sont explicites et modifiables via `config.yaml`.
- Les modules critiques (VPN, Tor, DNS) sont isolés dans `core/` pour audit facilité.
- Les containers utilisés sont basés sur images officielles (`images:debian`, etc.).

---

## 🛡️ Recommandations

- Exécuter **Anonyme** dans une VM dédiée ou un environnement jetable.
- Utiliser des snapshots pour restaurer l’état initial après chaque session.
- Vérifier régulièrement les mises à jour des outils tiers (Tor, VPN, DNSCrypt).
- Intégrer des outils de monitoring réseau pour détecter les fuites ou comportements anormaux.

---

## 📬 Signalement de vulnérabilités

Si vous identifiez une faille ou un comportement non sécurisé dans **Anonyme**, merci de la signaler via :

- Email : `livensonpablo4@gmail.com`
---

## 🧭 Licence et éthique

Ce projet est distribué sous licence MIT, avec une clause éthique : toute utilisation malveillante ou non consentie est strictement interdite.

> “L’anonymat est une protection, pas une arme.”