# IWALESIN Co-operative App Structure

## 📱 App Flow Diagram

```
┌─────────────────────────────────────────────────────────────┐
│                      SPLASH / LOGIN                          │
│  ┌────────────────────────────────────────────────────┐     │
│  │  • Logo Fade-in Animation                          │     │
│  │  • Card Number / Phone Number Input                │     │
│  │  • Password Input                                   │     │
│  │  • Login Button                                     │     │
│  └────────────────────────────────────────────────────┘     │
└─────────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────────┐
│                      MAIN DASHBOARD                          │
│  ┌────────────────────────────────────────────────────┐     │
│  │  App Bar: Title | Notifications | Settings         │     │
│  ├────────────────────────────────────────────────────┤     │
│  │  Profile Card                                       │     │
│  │  ┌──────────────────────────────────────────┐     │     │
│  │  │ [Photo] Name: John Doe                   │     │     │
│  │  │         Card: COOP-2024-0234             │     │     │
│  │  └──────────────────────────────────────────┘     │     │
│  ├────────────────────────────────────────────────────┤     │
│  │  Quick Overview                                     │     │
│  │  ┌──────────────┐  ┌──────────────┐              │     │
│  │  │ Savings      │  │ Shares       │              │     │
│  │  │ ₦250,000     │  │ ₦150,000     │              │     │
│  │  └──────────────┘  └──────────────┘              │     │
│  │  ┌──────────────┐  ┌──────────────┐              │     │
│  │  │ Active Loan  │  │ Remaining    │              │     │
│  │  │ ₦100,000     │  │ ₦40,000      │              │     │
│  │  └──────────────┘  └──────────────┘              │     │
│  ├────────────────────────────────────────────────────┤     │
│  │  Loan Repayment Progress                           │     │
│  │  ┌──────────────────────────────────────────┐     │     │
│  │  │ [████████████░░░░░░░░] 60%              │     │     │
│  │  │ Repaid: ₦60,000 | Remaining: ₦40,000    │     │     │
│  │  │ Next: ₦10,000 on 25 Feb 2026            │     │     │
│  │  └──────────────────────────────────────────┘     │     │
│  ├────────────────────────────────────────────────────┤     │
│  │  Quick Actions                                      │     │
│  │  ┌──────┐ ┌──────┐ ┌──────┐ ┌──────┐             │     │
│  │  │Savings│ │Repay │ │Announ│ │Trans │             │     │
│  │  └──────┘ └──────┘ └──────┘ └──────┘             │     │
│  └────────────────────────────────────────────────────┘     │
│  ┌────────────────────────────────────────────────────┐     │
│  │  Bottom Navigation                                  │     │
│  │  [Dashboard] [Savings] [Loans] [Shares] [History]  │     │
│  └────────────────────────────────────────────────────┘     │
└─────────────────────────────────────────────────────────────┘
         ↓           ↓         ↓        ↓           ↓
    ┌────────┐  ┌────────┐ ┌──────┐ ┌──────┐  ┌──────────┐
    │Dashboard│  │Savings │ │Loans │ │Shares│  │Transactions│
    └────────┘  └────────┘ └──────┘ └──────┘  └──────────┘
```

## 🗂️ Folder Structure

```
iwalesin/
│
├── lib/
│   ├── auth/                           # Authentication Module
│   │   └── login_screen.dart           # Login with animation
│   │
│   ├── core/                           # Core Utilities
│   │   ├── app_colors.dart             # Color constants
│   │   ├── constants.dart              # App constants
│   │   └── theme.dart                  # Theme config
│   │
│   ├── dashboard/                      # Dashboard Module
│   │   └── dashboard_screen.dart       # Main dashboard + home
│   │
│   ├── savings/                        # Savings Module
│   │   └── savings_screen.dart         # Savings management
│   │
│   ├── loans/                          # Loans Module
│   │   └── loans_screen.dart           # Loans & repayments
│   │
│   ├── screens/                        # Additional Screens
│   │   ├── shares_screen.dart          # Shares management
│   │   ├── transactions_screen.dart    # Transaction history
│   │   └── announcements_screen.dart   # Announcements
│   │
│   ├── widgets/                        # Reusable Widgets
│   │   ├── profile_card.dart           # Profile display
│   │   └── summary_card.dart           # Summary cards
│   │
│   ├── models/                         # Data Models
│   │   ├── user_model.dart             # User data
│   │   ├── transaction_model.dart      # Transaction data
│   │   └── announcement_model.dart     # Announcement data
│   │
│   └── main.dart                       # App entry point
│
├── assets/                             # Assets
│   ├── images/                         # Images folder
│   ├── logo.png                        # App logo (add yours)
│   └── README.md                       # Assets guide
│
├── android/                            # Android config
├── ios/                                # iOS config
├── web/                                # Web config
│
├── pubspec.yaml                        # Dependencies
├── README.md                           # Main documentation
├── SETUP_GUIDE.md                      # Setup instructions
├── FEATURES.md                         # Features checklist
├── PROJECT_SUMMARY.md                  # Project summary
├── QUICK_REFERENCE.md                  # Quick reference
└── APP_STRUCTURE.md                    # This file
```

## 🎯 Feature Modules

### 1. Authentication Module
```
auth/
└── login_screen.dart
    ├── Logo Animation (fade-in)
    ├── Form Animation (slide-up)
    ├── Card Number / Phone Input
    ├── Password Input
    ├── Login Button
    └── Navigation to Dashboard
```

### 2. Dashboard Module
```
dashboard/
└── dashboard_screen.dart
    ├── Profile Card Widget
    ├── Summary Cards (4)
    ├── Loan Progress Widget
    ├── Quick Actions (4)
    └── Bottom Navigation (5 tabs)
```

### 3. Savings Module
```
savings/
└── savings_screen.dart
    ├── Total Savings Card
    ├── Savings Breakdown (3 types)
    ├── Recent Transactions
    ├── Add Savings Dialog
    └── Floating Action Button
```

### 4. Loans Module
```
loans/
└── loans_screen.dart
    ├── Active Loan Card
    ├── Repayment Schedule
    ├── Payment History
    ├── Make Payment Dialog
    └── Floating Action Button
```

### 5. Shares Module
```
screens/
└── shares_screen.dart
    ├── Total Shares Card
    ├── Share Statistics
    ├── Purchase History
    ├── Buy Shares Dialog
    └── Floating Action Button
```

### 6. Transactions Module
```
screens/
└── transactions_screen.dart
    ├── Filter Chips (5 types)
    ├── Date Grouping
    ├── Transaction List
    └── Transaction Details
```

### 7. Announcements Module
```
screens/
└── announcements_screen.dart
    ├── Announcement Cards
    ├── Important Badges
    ├── Date Display
    └── Scrollable List
```

## 🧩 Widget Hierarchy

```
MaterialApp
└── LoginScreen (Initial)
    └── DashboardScreen (After Login)
        ├── AppBar
        │   ├── Title
        │   ├── Notifications Button → AnnouncementsScreen
        │   └── Settings Button
        │
        ├── Body (Indexed Stack)
        │   ├── [0] DashboardHome
        │   │   ├── ProfileCard
        │   │   ├── SummaryCard (x4)
        │   │   ├── Loan Progress Container
        │   │   └── QuickActionCard (x4)
        │   │
        │   ├── [1] SavingsScreen
        │   │   ├── Total Card
        │   │   ├── SavingsTypeCard (x3)
        │   │   ├── TransactionTile (list)
        │   │   └── FloatingActionButton
        │   │
        │   ├── [2] LoansScreen
        │   │   ├── Active Loan Card
        │   │   ├── RepaymentScheduleCard (list)
        │   │   ├── RepaymentHistoryTile (list)
        │   │   └── FloatingActionButton
        │   │
        │   ├── [3] SharesScreen
        │   │   ├── Total Shares Card
        │   │   ├── StatCard (x2)
        │   │   ├── ShareTransactionTile (list)
        │   │   └── FloatingActionButton
        │   │
        │   └── [4] TransactionsScreen
        │       ├── FilterChip (x5)
        │       └── TransactionTile (list)
        │
        └── BottomNavigationBar (5 items)
```

## 🎨 Design System

### Color Palette
```
Primary Colors:
├── Primary:      #2E7D32 (Main Green)
├── Primary Dark: #1B5E20 (Dark Green)
└── Accent:       #4CAF50 (Light Green)

Semantic Colors:
├── Success:      #4CAF50 (Green)
├── Error:        #F44336 (Red)
├── Warning:      #FF9800 (Orange)
└── Info:         #2196F3 (Blue)

Neutral Colors:
├── Background:   #F5F5F5 (Light Gray)
├── Card:         #FFFFFF (White)
├── Text Primary: #212121 (Dark Gray)
└── Text Secondary: #757575 (Gray)
```

### Typography
```
Headings:
├── H1: 32px, Bold
├── H2: 24px, Bold
├── H3: 20px, Bold
└── H4: 18px, Bold

Body:
├── Body 1: 16px, Regular
├── Body 2: 14px, Regular
└── Caption: 12px, Regular
```

### Spacing
```
Padding/Margin:
├── XS:  4px
├── S:   8px
├── M:   12px
├── L:   16px
├── XL:  24px
└── XXL: 32px
```

## 🔄 Data Flow

```
User Input
    ↓
UI Component
    ↓
[Future: State Management]
    ↓
[Future: API Service]
    ↓
[Future: Backend]
    ↓
Response
    ↓
Update UI
```

## 📊 Screen Breakdown

| Screen | Widgets | Lines | Complexity |
|--------|---------|-------|------------|
| Login | 1 main + form | ~350 | Medium |
| Dashboard | 1 main + 2 sub | ~450 | High |
| Savings | 1 main + 2 sub | ~350 | Medium |
| Loans | 1 main + 2 sub | ~450 | High |
| Shares | 1 main + 2 sub | ~400 | Medium |
| Transactions | 1 main + 2 sub | ~350 | Medium |
| Announcements | 1 main + 1 sub | ~200 | Low |

## 🎯 Navigation Map

```
Login Screen
    ↓ (on success)
Dashboard
    ├── Bottom Nav → Savings
    ├── Bottom Nav → Loans
    ├── Bottom Nav → Shares
    ├── Bottom Nav → Transactions
    ├── App Bar → Announcements
    ├── Quick Action → Savings
    ├── Quick Action → Loans
    ├── Quick Action → Announcements
    └── Quick Action → Transactions
```

---

**This structure provides a clear, scalable foundation for your co-operative app!** 🏗️
