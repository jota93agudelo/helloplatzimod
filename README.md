# Ahorrita 💰

Aplicación móvil **exclusiva para iOS** para gestionar tus finanzas personales y alcanzar tus objetivos de ahorro.

## Funcionalidades

### 📊 Resumen (Dashboard)
- Balance total (ingresos − gastos).
- Ingresos y gastos del mes en curso.
- Gráfica de gastos por categoría (Swift Charts).
- Vista rápida del progreso de todas tus metas de ahorro.

### 💸 Movimientos
- Registro de **ingresos** y **gastos** con descripción, monto, categoría, fecha y nota.
- Categorías predefinidas: Salario, Alimentación, Transporte, Vivienda, Servicios, Salud, Entretenimiento, Educación y Otros.
- Eliminación con gesto de deslizar.

### 🎯 Metas de ahorro
- Crea metas con nombre, monto objetivo, icono y fecha límite opcional.
- Registra **aportes** a cada meta y visualiza el progreso con barras.
- **Aporte mensual sugerido**: la app calcula cuánto deberías ahorrar cada mes para cumplir la meta antes de la fecha límite.
- Celebración visual al completar una meta. 🎉

## Tecnologías

| Componente | Tecnología |
|---|---|
| UI | SwiftUI |
| Persistencia | SwiftData (local, sin servidor) |
| Gráficas | Swift Charts |
| Plataforma | iOS 17.0+ (solo iPhone) |

Sin dependencias de terceros: todo es framework nativo de Apple.

## Requisitos

- macOS con **Xcode 15** o superior.
- [XcodeGen](https://github.com/yonaskolb/XcodeGen) para generar el proyecto (`brew install xcodegen`).

## Cómo ejecutar

```bash
# 1. Clonar el repositorio
git clone https://github.com/jota93agudelo/helloplatzimod.git
cd helloplatzimod

# 2. Generar el proyecto de Xcode
xcodegen generate

# 3. Abrir en Xcode
open Ahorrita.xcodeproj
```

Luego selecciona un simulador de iPhone (o tu dispositivo) y presiona **⌘R**.

## Estructura del proyecto

```
Ahorrita/
├── AhorritaApp.swift              # Punto de entrada + contenedor SwiftData
├── Models/
│   ├── Transaction.swift          # Movimientos (ingresos/gastos) y categorías
│   └── SavingsGoal.swift          # Metas de ahorro y aportes
├── Utilities/
│   └── CurrencyFormatter.swift    # Formato de moneda según la región del usuario
└── Views/
    ├── ContentView.swift          # TabView principal
    ├── Dashboard/
    │   └── DashboardView.swift    # Resumen con balance y gráficas
    ├── Transactions/
    │   ├── TransactionsListView.swift
    │   └── AddTransactionView.swift
    └── Goals/
        ├── GoalsListView.swift
        ├── GoalDetailView.swift
        ├── AddGoalView.swift
        └── AddContributionView.swift
```

## Privacidad

Todos los datos se guardan **localmente en el dispositivo** con SwiftData. La app no requiere conexión a internet ni envía información a ningún servidor.
