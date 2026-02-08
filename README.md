\# ESXi Automation - PowerCLI Project



\## 📌 Thème

Automatisation des tâches ESXi avec PowerCLI  

(Création de VM, Snapshots, Reporting, Idempotence et Gestion d’erreurs)



---



\## 🎯 Objectif du projet



Automatiser les tâches courantes d’un serveur VMware ESXi via PowerCLI :



\- Provisioning (création de machines virtuelles)

\- Création de snapshots

\- Reporting (inventaire des ressources)

\- Démonstration d’idempotence

\- Gestion des erreurs



---



\## 🖥️ Environnement utilisé



\- Windows 10/11

\- PowerShell

\- VMware PowerCLI

\- Serveur VMware ESXi 7.x

\- Connexion HTTPS (port 443)



---



\## ⚙️ Pré-requis



1\. Installer VMware PowerCLI :



```powershell

Install-Module -Name VMware.PowerCLI -Scope CurrentUser -AllowClobber



