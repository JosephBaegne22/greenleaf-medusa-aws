# 🌿 Greenleaf — Déploiement de Medusa sur AWS  
### Infrastructure as Code avec Terraform & Ansible

Ce projet a pour objectif de déployer une plateforme e-commerce **Medusa** sur **AWS** en respectant les bonnes pratiques **Cloud / DevOps** :
- sécurité
- haute disponibilité
- scalabilité
- automatisation
- maîtrise des coûts (FinOps)

> 🔁 **Magento**, initialement envisagé, a été remplacé par **Medusa** car Magento est lourd et complexe à installer, tandis que Medusa est plus moderne, headless et mieux adapté à une architecture cloud.

---

## 🎯 Objectifs du projet

- Créer une infrastructure AWS **entièrement automatisée**
- Utiliser **Terraform** pour l’infrastructure
- Utiliser **Ansible** pour le déploiement applicatif
- Déployer une application web **scalable et sécurisée**
- Respecter une architecture **réseau public / privé**
- Préparer une base solide pour un e-commerce moderne

---

## 🏗️ Architecture globale

### Vue d’ensemble

- Région AWS : **eu-west-1 (Irlande)**
- Application exposée via un **Application Load Balancer**
- Instances **EC2 en subnets privés**
- Accès Internet contrôlé
- Aucun secret AWS stocké sur les serveurs

### Composants AWS utilisés

- VPC
- Subnets publics et privés
- Internet Gateway
- NAT Gateway
- Security Groups
- IAM Role + Instance Profile
- Application Load Balancer (ALB)
- Auto Scaling Group (à venir)
- EC2 (Amazon Linux)
- RDS PostgreSQL (à venir)
- ElastiCache Redis (à venir)
- S3 (à venir)

---

## 📁 Structure du projet

```text
greenleaf-medusa-aws/
├── terraform/
│   ├── envs/
│   │   └── dev/                 # Environnement DEV
│   │       ├── main.tf
│   │       ├── outputs.tf
│   │       └── variables.tf
│   └── modules/
│       ├── network/             # VPC, subnets, IGW, NAT
│       ├── security/            # Security Groups
│       ├── iam/                 # IAM Role + Instance Profile
│       ├── alb/                 # Application Load Balancer
│       └── compute/             # ASG + Launch Template (en cours)
├── ansible/                     # Déploiement Medusa (à venir)
├── docs/                        # Documentation complémentaire
├── .gitignore
└── README.md

✅ Étapes réalisées
🔹 Étape 1 — Préparation de l’environnement

Installation de Terraform

Installation de AWS CLI

Configuration de l’accès AWS

Initialisation du dépôt Git

🔹 Étape 2 — Réseau AWS (Terraform)

Objectif : isoler et sécuriser l’infrastructure.

Création d’une VPC (10.0.0.0/16)

2 subnets publics (ALB)

2 subnets privés (EC2, DB)

Internet Gateway

NAT Gateway

📍 Comment vérifier :

AWS Console → VPC → Subnets

Les subnets publics ont une IP publique

Les subnets privés n’en ont pas

🔹 Étape 3 — Sécurité (Security Groups)

Principe : moindre privilège

Composant	Ports autorisés	Source
ALB	80 / 443	Internet
Application	9000	ALB uniquement
PostgreSQL	5432	Application uniquement
Redis	6379	Application uniquement

📍 Vérification :

EC2 → Security Groups

Aucun accès DB/Redis depuis Internet

🔹 Étape 4 — IAM (Sécurité des accès)

Création d’un IAM Role pour EC2

Création d’un Instance Profile

Permissions :

AmazonSSMManagedInstanceCore

CloudWatchAgentServerPolicy

AmazonS3FullAccess

🎯 Avantage :

Aucune clé AWS stockée sur les serveurs

Administration possible sans SSH

📍 Vérification :

IAM → Roles → greenleaf-ec2-role-tf

🔹 Étape 5 — Application Load Balancer

ALB public

Target Group (port 9000)

Listener HTTP 80

📍 Vérification :

EC2 → Load Balancers

DNS public disponible

Exemple :

http://greenleaf-alb-xxxxxxxx.eu-west-1.elb.amazonaws.com

🔎 Tester l’infrastructure actuelle
Récupérer le DNS de l’ALB
terraform output -raw alb_dns_name

Tester depuis le navigateur
http://<ALB_DNS>


⚠️ Les targets peuvent être unhealthy tant que les EC2 ne sont pas encore déployées.

🚧 Étapes restantes

Auto Scaling Group + EC2

RDS PostgreSQL

Redis (ElastiCache)

Déploiement Medusa avec Ansible

Stockage des médias avec S3

HTTPS (ACM + redirection)

Monitoring (CloudWatch)

FinOps (maîtrise des coûts)

Documentation finale et soutenance


👤 Auteur

Projet réalisé par  Ton Joseph BAEGNE
Dans le cadre d’un projet Cloud / DevOps.