# e_commerce

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


## Unlocking User Intent: A Micro-Interaction Analytics Pipeline for Real-Time Decision Support (Featuring a Flutter E-Commerce Demo)

This project demonstrates how mobile applications can be transformed into intelligent Decision Support Systems (DSS) by capturing and analyzing intra-app micro-interactions in real time.

The prototype is built using Flutter and simulates an e-commerce environment where user behavior such as taps, navigation flows, screen time, and category preferences are tracked efficiently in the background without affecting user experience.

---

## 🎯 Project Objective



• Real-time user intent detection  
• Screen-time based behavioral insights  
• Background event collection with minimal resource usage  
• Offline behavioral logging for analytics research  
• Foundation for real-time recommendation systems  

---

## 🧠 Key Concept: Micro-Interaction Analytics

Micro-interactions are subtle behavioral signals generated during user sessions, including:

• Product click patterns  
• Category browsing behavior  
• Scroll activity  
• Screen navigation flows  
• Dwell time on product pages  

By capturing these signals, mobile apps can evolve from passive interfaces into proactive decision-support systems.

---

## 🏗️ System Architecture

### Mobile-Side Pipeline

Flutter UI  
→ Interaction Capture Layer  
→ Screen Time Tracker  
→ Interaction Tracker  
→ Event Buffer Queue  
→ Local JSON Storage  
→ API Sync Layer  

### Example Event

```json
{
  "type": "product_click",
  "timestamp": "2026-03-14T10:22:11Z",
  "metadata": {
    "product_name": "Men Item 4",
    "category": "Men"
  }
}
