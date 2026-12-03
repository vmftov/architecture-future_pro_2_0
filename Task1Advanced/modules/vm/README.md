# Описание модуля vm

В модуле создаётся виртуальная машина с именем **vm**, а также сеть и загрузочный диск.

### Обязательные параметры

- **cores** - Кол-во vCPU
- **memory** - Объем RAM, в Гб
- **disk_name** - Имя загрузочного диска
- **subnet_name** - Имя подсети
- **ssh_keys** - Имя пользователя и SSH-ключ в формате (имя пользователя:ssh ключ)

### Опциональные параметры

- **zone** - Зона доступности (по умолчанию, **ru-central1-d**)
- **vm_name** - Наименование виртуальной машины (по умолчанию, **vm**)
- **platform_id** - Платформа (по умолчанию, **standard-v3**)
- **network_name** - Имя сети (по умолчанию, **network1**)
- **nat** - Флаг доступа в интернет (по умолчанию, **true**)
- **subnet_v4_cidr_blocks** - Список блоков внутренних IPv4-адресов (по умолчанию, **["192.168.10.0/24"]**)
- **disk_image_family** - ОС загрузочного диска (по умолчанию, **ubuntu-2204-lts**)
- **disk_type** - Тип загрузочного диска (по умолчанию, **network-ssd**)
- **disk_size** - Размер загрузочного диска, в Гб (по умолчанию, **10**)

### Выходы

- **vm_id** - ID виртуальной машины
- **vm_name** - Имя виртуальной машины
- **vm_internal_ip** - Внутренний IP адрес машины
- **vm_public_ip** - Внешний (публичный) IP адрес машины
- **disk_name** - Имя загрузочного диска
- **disk_id** - ID загрузочного диска
- **subnet_name** - Имя подсети
- **subnet_id** - ID подсети

### Запуск

Предварительная подготовка:

1. Создать файл **%appdata%\terraform.rc** если работа идёт в Windows c содержимым:
    ```hcl
    provider_installation {
      network_mirror {
        url = "https://terraform-mirror.yandexcloud.net/"
        include = ["registry.terraform.io/*/*"]
      }
      direct {
        exclude = ["registry.terraform.io/*/*"]
      }
    }
    ```

Для создания виртуальной машины, необходимо:

1. Перейти в корневую папку, где лежит файл **provider.tf**.

2. Задать переменные окружения:
    - `export YC_SERVICE_ACCOUNT_KEY_FILE="<service_account_key.json>"` если используется ключ авторизации
    - `export YC_TOKEN="$(yc iam create-token --impersonate-service-account-id <ID сервисного аккаунта>)"` если используется API токен (с помощью Yandex Cloud CLI)
    - `export YC_CLOUD_ID="<ID облака>"`
    - `export YC_FOLDER_ID="<ID каталога>"`

3. Выполнить команду `terraform init` для инициализации провайдера

4. Если предполагается одновременное создание ресурсов для нескольких сред:
    - Выполнить команду `terraform workspace new dev|stage|prod` для создания изолированного окружения для текущего набора ресурсов (изоляции файлов состояния terraform)
    - Выполнить команду `terraform workspace select dev|stage|prod` для переключения на конкретную среду

5. Выполнить команду `terraform plan -var-file=...` для проверки вносимых изменений, указав путь к файлу со значениями переменных среды

6. Выполнить команду `terraform apply -var-file=...` для создания ресурсов, указав путь к файлу со значениями переменных среды. На вопрос "Do you want to perform these actions?" ввести "yes" или использовать флаг `-auto-approve`.

Вместо многоточия использовать путь к файлу со значениями переменных среды:

- Для dev среды `-var-file=envs/dev/variables.tfvars`
- Для stage среды `-var-file=envs/stage/variables.tfvars`
- Для prod среды `-var-file=envs/prod/variables.tfvars`

### Удаление

Для удаления всех созданных ресурсов:

1. Выполнить команду `terraform workspace select dev|stage|prod`, если использовались окружения

2. Выполнить команду `terraform destroy -var-file=...`, указав путь к файлу со значениями переменных среды. На вопрос "Do you really want to destroy all resources?" ввести "yes" или использовать флаг `-auto-approve`.

3. Выполнить команду `terraform workspace delete dev|stage|prod` для удаления окружения, если использовались окружения
