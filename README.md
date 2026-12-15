# DevOps Cloud Infrastructure & Automation Projects

Koleksi implementasi infrastruktur *cloud-native*, observabilitas sistem, keamanan CI/CD tanpa kredensial statis, jaringan DNS privat, modularitas *Infrastructure as Code* (IaC), serta *pipeline* pembangunan *Golden AMI* pada ekosistem **Amazon Web Services (AWS)** dan **Docker**.

- **Penyusun**: Amos Baringbing
- **Institusi**: Institut Teknologi Del
- **Direktori Laporan Lengkap**: [`Dokumen_Laporan_Praktikum_DevOps/`](./Dokumen_Laporan_Praktikum_DevOps)

---

## Daftar Isi

- [Dokumen Laporan Teknis (Word & PDF)](#dokumen-laporan-teknis-word--pdf)
- [Dokumentasi Visual & Ringkasan Praktikum](#dokumentasi-visual--ringkasan-praktikum)
  - [1. Proyek 04 — Prometheus Observability Stack](#1-proyek-04--prometheus-observability-stack)
  - [2. Proyek 08 — Amazon EKS Fargate App Deployment](#2-proyek-08--amazon-eks-fargate-app-deployment)
  - [3. Proyek 09 — GitHub Actions OIDC AWS Integration](#3-proyek-09--github-actions-oidc-aws-integration)
  - [4. Proyek 10 — AWS Route 53 Private Hosted Zone](#4-proyek-10--aws-route-53-private-hosted-zone)
  - [5. Modul Generic Infra Code — Reusable AWS EC2 Terraform Module](#5-modul-generic-infra-code--reusable-aws-ec2-terraform-module)
  - [6. Modul Platform Tools — Golden AWS AMI Pipeline (Packer & Ansible)](#6-modul-platform-tools--golden-aws-ami-pipeline-packer--ansible)
- [Daftar Direktori Proyek Lengkap](#daftar-direktori-proyek-lengkap)

---

## Dokumen Laporan Teknis (Word & PDF)

Seluruh modul praktikum telah didokumentasikan secara mendalam menggunakan standar tata letak A4 (margin 4-3-4-3 cm, *Times New Roman* 12 pt, spasi 1,5, Daftar Isi, Daftar Tabel, dan Daftar Gambar otomatis) pada folder [`Dokumen_Laporan_Praktikum_DevOps`](./Dokumen_Laporan_Praktikum_DevOps):

| Modul | Dokumen Word (`.docx`) | Dokumen PDF (`.pdf`) | Halaman |
| :--- | :--- | :--- | :---: |
| **Kompilasi Gabungan (Semua 6 Lab)** | [Dokumen Gabungan (.docx)](./Dokumen_Laporan_Praktikum_DevOps/Dokumen%20Gabungan%20-%20Kompilasi%20Lengkap%20Modul%20Praktikum%20DevOps%20(Amos%20Baringbing).docx) | [Dokumen Gabungan (.pdf)](./Dokumen_Laporan_Praktikum_DevOps/Dokumen%20Gabungan%20-%20Kompilasi%20Lengkap%20Modul%20Praktikum%20DevOps%20(Amos%20Baringbing).pdf) | 190 |
| **Modul 01 — Proyek 04 Prometheus** | [Modul 01 (.docx)](./Dokumen_Laporan_Praktikum_DevOps/Modul%2001%20-%20Proyek%2004%20Prometheus%20Observability%20Stack.docx) | [Modul 01 (.pdf)](./Dokumen_Laporan_Praktikum_DevOps/Modul%2001%20-%20Proyek%2004%20Prometheus%20Observability%20Stack.pdf) | 44 |
| **Modul 02 — Proyek 08 EKS Fargate** | [Modul 02 (.docx)](./Dokumen_Laporan_Praktikum_DevOps/Modul%2002%20-%20Proyek%2008%20Amazon%20EKS%20Fargate%20App%20Deployment.docx) | [Modul 02 (.pdf)](./Dokumen_Laporan_Praktikum_DevOps/Modul%2002%20-%20Proyek%2008%20Amazon%20EKS%20Fargate%20App%20Deployment.pdf) | 36 |
| **Modul 03 — Proyek 09 GitHub OIDC** | [Modul 03 (.docx)](./Dokumen_Laporan_Praktikum_DevOps/Modul%2003%20-%20Proyek%2009%20GitHub%20Actions%20OIDC%20AWS%20Integration.docx) | [Modul 03 (.pdf)](./Dokumen_Laporan_Praktikum_DevOps/Modul%2003%20-%20Proyek%2009%20GitHub%20Actions%20OIDC%20AWS%20Integration.pdf) | 32 |
| **Modul 04 — Proyek 10 Route 53** | [Modul 04 (.docx)](./Dokumen_Laporan_Praktikum_DevOps/Modul%2004%20-%20Proyek%2010%20AWS%20Route%2053%20Private%20Hosted%20Zone.docx) | [Modul 04 (.pdf)](./Dokumen_Laporan_Praktikum_DevOps/Modul%2004%20-%20Proyek%2010%20AWS%20Route%2053%20Private%20Hosted%20Zone.pdf) | 30 |
| **Modul 05 — Generic Infra EC2** | [Modul 05 (.docx)](./Dokumen_Laporan_Praktikum_DevOps/Modul%2005%20-%20Generic%20Infra%20Code%20Reusable%20AWS%20EC2%20Terraform%20Module.docx) | [Modul 05 (.pdf)](./Dokumen_Laporan_Praktikum_DevOps/Modul%2005%20-%20Generic%20Infra%20Code%20Reusable%20AWS%20EC2%20Terraform%20Module.pdf) | 29 |
| **Modul 06 — Platform Tools AMI** | [Modul 06 (.docx)](./Dokumen_Laporan_Praktikum_DevOps/Modul%2006%20-%20Platform%20Tools%20Golden%20AWS%20AMI%20Pipeline%20Packer%20Ansible.docx) | [Modul 06 (.pdf)](./Dokumen_Laporan_Praktikum_DevOps/Modul%2006%20-%20Platform%20Tools%20Golden%20AWS%20AMI%20Pipeline%20Packer%20Ansible.pdf) | 40 |

---

## Dokumentasi Visual & Ringkasan Praktikum

### 1. Proyek 04 — Prometheus Observability Stack
Direktori: [`04-prometheus-observability-stack/`](./04-prometheus-observability-stack)

Orkestrasi empat layanan pemantauan (**Prometheus**, **Grafana**, **Node Exporter**, dan **Alertmanager**) menggunakan Docker Compose pada jaringan *bridge* internal `monitor`, termasuk resolusi DNS internal antar-container, pemetaan port Grafana `3001:3000`, visualisasi *dashboard* **Node Exporter Full (ID 1860)**, serta simulasi peringatan `InstanceDown` dan pemulihan otomatis.

| Orkestrasi Docker Compose (4 Container Aktif) | Dashboard Real-Time Grafana (ID 1860) |
| :---: | :---: |
| ![Docker Compose Aktif](./assets/screenshots/lab01-docker-compose-running.png) | ![Grafana Node Exporter Full](./assets/screenshots/lab01-grafana-node-exporter-dashboard.png) |

| Deteksi Alert `InstanceDown` di Prometheus | Penerusan Alert Aktif di Alertmanager |
| :---: | :---: |
| ![Prometheus Alerts](./assets/screenshots/lab01-prometheus-alert-firing.png) | ![Alertmanager Active](./assets/screenshots/lab01-alertmanager-active.png) |

---

### 2. Proyek 08 — Amazon EKS Fargate App Deployment
Direktori: [`08-fargate-app-deployment/`](./08-fargate-app-deployment)

Penyediaan fondasi jaringan VPC Multi-AZ (`10.0.0.0/16`) berbasis Terraform (`tf-vpc`) dengan perbaikan atribut `domain = "vpc"` pada `aws_eip`, konfigurasi klaster privat Amazon EKS Fargate (`eks-fargate.yaml` & `fp-game.yaml`), serta pengujian kompilasi *Helm Chart* `game-2048` dengan anotasi **Network Load Balancer (NLB)** mode target IP.

| Simulasi `terraform plan` 17 Resource VPC | Manifest Klaster Privat EKS Fargate |
| :---: | :---: |
| ![Terraform Plan VPC](./assets/screenshots/lab02-tf-vpc-plan-17-resources.png) | ![EKS Fargate Manifest](./assets/screenshots/lab02-eks-fargate-manifest.png) |

**Hasil Uji Render Manifest Kubernetes (`helm template game-2048 --set namespace=game-ns`)**:

![Helm Template Render](./assets/screenshots/lab02-helm-template-render.png)

---

### 3. Proyek 09 — GitHub Actions OIDC AWS Integration
Direktori: [`09-github-action-oidc-aws/`](./09-github-action-oidc-aws)

Implementasi autentikasi *keyless* CI/CD antara GitHub Actions dan AWS IAM melalui protokol **OpenID Connect (OIDC)** dan **AWS STS**, dilengkapi penarikan sidik jari SHA-1 sertifikat TLS GitHub secara dinamis, penguncian *Trust Policy* pada klaim `aud` dan `sub`, serta definisi *workflow* `.github/workflows/aws-oidc-deploy.yml`.

**Arsitektur Pertukaran Token OIDC GitHub Actions & AWS IAM**:

![Arsitektur GitHub Actions OIDC AWS](./09-github-action-oidc-aws/ACTIONS-OIDC-YT-2.png)

| Workflow GitHub Actions (`id-token: write`) | Simulasi `terraform plan` 3 Resource IAM & TLS Thumbprint |
| :---: | :---: |
| ![GitHub Actions OIDC Workflow](./assets/screenshots/lab03-github-actions-oidc-workflow.png) | ![Terraform Plan OIDC IAM](./assets/screenshots/lab03-oidc-terraform-plan.png) |

---

### 4. Proyek 10 — AWS Route 53 Private Hosted Zone
Direktori: [`10-route53-private-hosted-zone/`](./10-route53-private-hosted-zone)

Perancangan infrastruktur DNS internal terisolasi menggunakan **Amazon Route 53 Private Hosted Zone** (`corp.internal`) berbasis Terraform dengan asosiasi lintas VPC (`aws_route53_zone_association` berbasis `for_each`) serta pendaftaran *record* `A` (`app.corp.internal`, `db.corp.internal`) dan `CNAME` (`api.corp.internal`).

**Arsitektur Resolusi DNS Privat VPC & Client-to-Site VPN**:

![Arsitektur Route 53 Private Hosted Zone](./10-route53-private-hosted-zone/image.png)

| Inisialisasi & Validasi Sintaks Terraform | Simulasi `terraform plan` 5 Resource DNS Privat |
| :---: | :---: |
| ![Route 53 Terraform Validate](./assets/screenshots/lab04-route53-validate.png) | ![Route 53 Terraform Plan](./assets/screenshots/lab04-route53-terraform-plan.png) |

---

### 5. Modul Generic Infra Code — Reusable AWS EC2 Terraform Module
Direktori: [`generic-infra-code/`](./generic-infra-code)

Pembedahan pola modularitas **Root Module** (`terraform/dev/ec2`) dan **Reusable Child Module** (`terraform/modules/ec2`) untuk penyediaan Amazon EC2 beserta Security Group dan distribusi lintas *subnet* berbasis operasi modulo *round-robin*, lengkap dengan pengujian *variable scoping* dan audit konfigurasi VPC.

| Inisialisasi Modul Lokal & `terraform validate` | Simulasi `terraform plan` EC2 & Security Group |
| :---: | :---: |
| ![EC2 Module Init Validate](./assets/screenshots/lab05-ec2-module-init-validate.png) | ![EC2 Module Terraform Plan](./assets/screenshots/lab05-ec2-module-terraform-plan.png) |

---

### 6. Modul Platform Tools — Golden AWS AMI Pipeline (Packer & Ansible)
Direktori: [`platform-tools/`](./platform-tools)

Otomasi pembangunan *immutable Golden AWS AMI* untuk layanan **Grafana**, **Sonatype Nexus Repository Manager 3**, dan **Prometheus** menggunakan **HashiCorp Packer HCL2** dan **Ansible Provisioner**, termasuk remediasi deklarasi `required_plugins` (`amazon v1.8.4` & `ansible v1.1.6`), perbaikan referensi *source* dan ekstensi *playbook*, serta validasi seluruh template melalui Docker.

| Validasi `nexus.pkr.hcl` & `grafana.pkr.hcl` | Validasi `vm.pkr.hcl` Prometheus & Consul SD |
| :---: | :---: |
| ![Packer Nexus Grafana Valid](./assets/screenshots/lab06-packer-nexus-grafana-valid.png) | ![Packer Prometheus Valid](./assets/screenshots/lab06-packer-prometheus-valid.png) |

---

## Daftar Direktori Proyek Lengkap

1. [`01-jenkins-setup`](./01-jenkins-setup) — Jenkins HA Setup on AWS
2. [`02-consul-sevice-discovery`](./02-consul-sevice-discovery) — Service Discovery Using Consul
3. [`03-scalable-java-app`](./03-scalable-java-app) — Scalable Java Application on AWS
4. [`04-prometheus-observability-stack`](./04-prometheus-observability-stack) — Prometheus Observability Stack (Docker Compose & Terraform)
5. [`05-aws-vpc-design-and-automation`](./05-aws-vpc-design-and-automation) — AWS VPC Design and Automation
6. [`06-aws-client-vpn-setup`](./06-aws-client-vpn-setup) — AWS Client to Site VPN Setup
7. [`07-pritunl-vpn-setup`](./07-pritunl-vpn-setup) — Pritunl VPN Setup
8. [`08-fargate-app-deployment`](./08-fargate-app-deployment) — Amazon EKS Fargate App Deployment (Terraform, eksctl & Helm)
9. [`09-github-action-oidc-aws`](./09-github-action-oidc-aws) — GitHub Actions OIDC AWS Integration
10. [`10-route53-private-hosted-zone`](./10-route53-private-hosted-zone) — AWS Route 53 Private Hosted Zone
11. [`generic-infra-code`](./generic-infra-code) — Reusable AWS EC2 Terraform Module
12. [`platform-tools`](./platform-tools) — Golden AWS AMI Pipeline (Packer & Ansible)
13. [`Dokumen_Laporan_Praktikum_DevOps`](./Dokumen_Laporan_Praktikum_DevOps) — Dokumen Laporan Praktikum Lengkap (`.docx`, `.pdf`, `.dotx`)
