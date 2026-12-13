Шубладзе Юрий

базовый балл 6
балл вместе с terraform 7

я выполнял задание через terraform:
сеть sigma-connect
подсеть sigma-subconnect 10.19.84.0/24
группа безопасности group
вм virtual
подключение по ssh, команды hostname, ip -brief address
внутренний ip 10.19.84.52
внешний ip 89.169.134.76

подтверждения в папке screenshots

для запуска нужны terraform, yandex cloud cli и ssh-ключ
команды выполнять в папке проекта

вход и выбор облака и каталога:
```bash
yc init
export YC_TOKEN="$(yc iam create-token)"
export YC_CLOUD_ID="$(yc config get cloud-id)"
export YC_FOLDER_ID="$(yc config get folder-id)"
```
создание ключа:
```bash
ssh-keygen -t ed25519 -f ~/.ssh/key
```
создание ресурсов:
```bash
terraform init
terraform plan
terraform apply
```
подключение к вм:
```bash
ssh -i ~/.ssh/key matt@89.169.134.76
```
если нужен другой ip то он в external-ip в terraform

проверка внутри вм:
```bash
hostname
ip -brief address
```
удаление ресурсов с компьютера из папки проекта:
```bash
terraform destroy
```
