# Карта контекстов

```mermaid
flowchart TD
    subgraph Med["Домен - Медицинская клиника"]
        Appointment["Регистрация/запись к врачу (Supporting)"]
        Payment["Оплата (Generic)"]
        PatientIntake["Приём пациента (Core)"]
        ClinicAnalysis["Аналитика клиник (Supporting)"]
    end

    subgraph Bank["Домен - Банк/финтех"]
        ClientMan["Управление клиентами (Generic)"]
        AccountMan["Ведение счетов и карт (Supporting)"]
        DebitMan["Управление вкладами (Core)"]
        CreditMan["Управление кредитами (Core)"]
        BankAnalysis["Аналитика банка/финтеха (Supporting)"]
    end

    subgraph Ai["Домен - ИИ"]
        DiagnosisAi["Диагностика пациентов (Core)"]
        CreditScoringAi["Кредитный скоринг (Core)"]
        AiMonetization["Монетизация ИИ (Core)"]
    end

    subgraph Office["Домен - Головной офис"]
        OfficeReports["Отчётность (Supporting)"]
    end

    %% Клиника
    Appointment -->|"OHS и PL, ACL<br/>Договор"| Payment
    Payment -->|"OHS и PL, ACL<br/>Чек"| Appointment

    Appointment -->|"OHS и PL, ACL<br/>Запись на приём"| PatientIntake
    PatientIntake -->|"OHS и PL<br/>Статус записи"| Appointment

    Appointment -->|"OHS и PL, ACL<br/>Договор и статус приёма"| ClinicAnalysis
    Payment -->|"OHS и PL, ACL<br/>Стоимость оплаченных услуг"| ClinicAnalysis
    ClinicAnalysis -->|"OHS и PL, ACL<br/>Показатели и отчётность клиник"| OfficeReports

    PatientIntake -->|"OHS и PL, ACL<br/>Причина обращения,<br/>Обезличенные мед. данные пациента"| DiagnosisAi
    DiagnosisAi -->|"OHS и PL, ACL<br/>Диагноз ИИ"| PatientIntake

    %% Банк
    ClientMan -->|"OHS и PL<br/>Данные клиентов"| AccountMan
    ClientMan -->|"OHS и PL, ACL<br/>Данные клиентов"| DebitMan
    ClientMan -->|"OHS и PL, ACL<br/>Данные клиентов"| CreditMan
    AccountMan -->|"OHS и PL, ACL<br/>Данные счетов"| DebitMan
    AccountMan -->|"OHS и PL, ACL<br/>Данные счетов"| CreditMan

    ClientMan -->|"OHS и PL, ACL<br/>Обезличенные данные клиентов"| BankAnalysis
    AccountMan -->|"OHS и PL, ACL<br/>Обезличенные данные счетов"| BankAnalysis
    DebitMan -->|"OHS и PL, ACL<br/>Обезличенные данные вкладов"| BankAnalysis
    CreditMan -->|"OHS и PL, ACL<br/>Обезличенные данные по кредитам"| BankAnalysis

    CreditMan -->|"OHS и PL, ACL<br/>Кредитная история,<br/>Обезличенные данные клиента"| CreditScoringAi
    CreditScoringAi -->|"OHS и PL, ACL<br/>Кредитный рейтинг"| CreditMan

    BankAnalysis -->|"OHS и PL, ACL<br/>Показатели и отчётность банка"| OfficeReports


    %% ИИ
    DiagnosisAi -->|"OHS и PL, ACL<br/>Модель"| AiMonetization

    %% Офис
    AiMonetization -->|"OHS и PL, ACL<br/>Показатели и отчётность"| OfficeReports
```
