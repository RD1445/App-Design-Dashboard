# 📱 AKVO IoT Device Management Platform

<p align="center">
  <img src="assets/banner.png" width="900">
</p>

<p align="center">
  <strong>A modern IoT monitoring and device management platform designed for Atmospheric Water Generators (AWGs), enabling real-time telemetry, analytics, remote control, automation, and fleet-wide monitoring.</strong>
</p>

---

## 🚀 Overview

AKVO is a full-stack IoT ecosystem developed during my internship for monitoring and managing connected devices from a centralized dashboard.

The platform provides real-time environmental monitoring, remote device control, automation workflows, alert management, analytics visualization, device onboarding, and fleet health tracking through an intuitive mobile-first interface.

---

## ✨ Key Features

| Feature | Description |
|----------|-------------|
| 📊 Real-Time Dashboard | Live device telemetry and operational status |
| 🌡️ Environmental Monitoring | Temperature & humidity tracking |
| 📍 Device Tracking | Location-based monitoring |
| 🚨 Smart Alerts | Fault detection and warning notifications |
| 🤖 Automation Engine | Rule-based device automation |
| 🎛️ Remote Control | Control connected devices remotely |
| 📈 Analytics | Trends, reports, and performance insights |
| 📶 Network Monitoring | Connectivity and signal diagnostics |
| 🔐 Secure Authentication | Login, OTP & 2FA support |
| 📱 Device Provisioning | QR-based onboarding system |

---

# 🏗️ System Architecture

```mermaid
flowchart LR

A[IoT Devices] --> B[Sensor Collection]

B --> C[Cloud Backend]

C --> D[Database]

C --> E[Analytics Engine]

C --> F[Automation Engine]

C --> G[Notification Service]

D --> H[Mobile Application]

E --> H

F --> H

G --> H
```

---

# 📲 Application Modules

| Module | Purpose |
|----------|---------|
| Authentication | Login, Signup, OTP Verification |
| Dashboard | Live device overview |
| Device Management | Device inventory and status |
| Analytics | Historical trends and insights |
| Alerts | Fault and warning management |
| Automation | Scheduled & rule-based actions |
| Remote Control | Device operation management |
| Reports | Performance and health reports |
| Settings | User and system configuration |

---

# 🔄 User Flow

```mermaid
flowchart TD

A[Login] --> B[Dashboard]

B --> C[View Devices]

C --> D[Device Details]

D --> E[Analytics]

D --> F[Remote Control]

D --> G[Automation]

B --> H[Alerts]

B --> I[Reports]

B --> J[Settings]
```

---

# 📊 Dashboard Metrics

The dashboard provides real-time monitoring of:

| Metric |
|----------|
| Temperature |
| Humidity |
| Power Status |
| Signal Strength |
| Device Health |
| CPU Usage |
| Network Speed |
| Active Alerts |
| Device Location |

---

# 🔔 Alert System

The platform automatically detects and reports:

| Alert Type |
|------------|
| High Temperature |
| Low Battery |
| Sensor Failure |
| Network Loss |
| Device Offline |
| Signal Weakness |
| Hardware Faults |

---

# 🤖 Automation Engine

Supported automation workflows include:

- Temperature-based actions
- Scheduled operations
- Night mode activation
- Battery protection rules
- Device restart automation
- Smart notification triggers

---

# 📱 UI Highlights

### Authentication
- Splash Screen
- Login
- Sign Up
- Password Recovery
- OTP Verification
- Two-Factor Authentication

### Monitoring
- Live Dashboard
- Device Health
- Device Location
- Sensor Monitoring

### Management
- Device Configuration
- Remote Controls
- Automation Rules
- Report Generation

### Settings
- Network Settings
- Notification Preferences
- Theme Customization
- User Profile Management

---

# 🎨 Design System

| Element | Style |
|----------|--------|
| Theme | Dark Mode |
| Accent Color | Neon Blue |
| UI Style | Modern Glassmorphism |
| Navigation | Bottom Navigation |
| Data Visualization | Interactive Charts |
| Icons | Minimalistic IoT Style |

---

# 🛠️ Tech Stack

| Layer | Technology |
|---------|------------|
| Frontend | Flutter |
| Backend | FastAPI |
| Database | Supabase |
| API | REST APIs |
| Authentication | JWT + OTP |
| Analytics | Real-Time Telemetry |
| Cloud | IoT Fleet Infrastructure |

---

# 📸 Screenshots

### Main Dashboard
<img src="assets/dashboard.png" width="850">

### Analytics
<img src="assets/analytics.png" width="850">

### Remote Control
<img src="assets/remote_control.png" width="850">

### Device Management
<img src="assets/device_management.png" width="850">

---

# 🎯 Project Objectives

- Centralized IoT device management
- Real-time telemetry visualization
- Intelligent automation workflows
- Predictive monitoring and analytics
- Improved operational efficiency
- Scalable fleet management architecture

---

# 👨‍💻 Author

**Raghul Deepan**

Internship Project • AKVO IoT Ecosystem
