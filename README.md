# 🌿 Landscaping Automation System (Jan 2022 – Mar 2023)

## 📌 Overview
The **Landscaping Automation System** is a Salesforce-based solution for automating recurring maintenance tasks such as gardening, grass cutting, and rooftop cleaning. It uses Lightning Web Components (LWC), Apex, Flow Builder, and Batch processing to efficiently manage **Work Orders** and **Service Appointments** for multiple maintenance contracts.  

This system enables supervisors to schedule tasks manually or automatically, while technicians can track assignments through the Field Service Mobile App for better operational visibility.  

---

## 🛠️ Technical Skills & Tools
- **Languages & Frameworks:** Apex, SOQL, Lightning Web Components (LWC), @wire, Imperative Apex  
- **Salesforce Features:** Flow Builder, Lightning Data Service (LDS), Lightning Edit Forms, NavigationMixin  
- **Automation:** Batch Apex, Scheduled Apex, Maintenance Plan Automation  
- **Apps & Integrations:** SharinPix App  

---

## ⚡ Key Features

1. **Automated Maintenance Plans**
   - Designed **LWC components** to manage recurring Work Orders and Service Appointments on weekly, monthly, or yearly schedules.  
   - Enabled automatic generation of tasks using **Batch Apex**, ensuring timely completion for multiple contracts.  

2. **Manual Task Scheduling**
   - Built **contractServiceScheduler LWC** for ad-hoc scheduling of field tasks such as gardening and rooftop cleaning.  
   - Supervisors can create Work Orders and Service Appointments directly from the home page.  

3. **Seamless Record Management**
   - Used **Lightning Data Service (LDS)** and **Lightning Edit Forms** for fast, page reload-free updates.  
   - Implemented **NavigationMixin** to redirect users to detailed Work Order or Service Appointment pages.  

4. **Interactive Dashboards**
   - Developed dashboards and **LWC components** to track:
     - Maintenance plan execution  
     - Task completion  
     - Technician performance  

5. **Field Service Mobile Integration**
   - Enabled technicians to monitor assigned tasks through **Field Service Mobile App**, improving field coordination and operational visibility.  

---

## 📁 Key Modules & Files
| Module / Component | Description |
|------------------|-------------|
| `contractServiceScheduler` | LWC component for manual task scheduling and recurring maintenance plans. |
| `ContractServiceController.cls` | Apex controller for LWC handling and Work Order creation logic. |
| `WorkOrderService.cls` | Apex service class that generates Work Orders based on contracts and frequencies. |
| `FrequencyHelper.cls` | Helper class to calculate service dates and frequencies for recurring tasks. |
| `ContractMaintenanceScheduler.cls` | Scheduled Apex class to automate Work Order and Service Appointment creation. |

---

## 📌 Custom Fields on Contract
| Field Name | Purpose |
|------------|---------|
| `Service_Frequency__c` | Stores frequency of maintenance (weekly/monthly/yearly). |
| `Service_Day__c` | Specifies the day of the week for service. |
| `Service_Date__c` | Date of the next scheduled service. |
| `Next_Service_Date__c` | Automatically calculated next service date based on frequency. |
| `Work_Type__c` | Type of maintenance work (e.g., gardening, rooftop cleaning). |
| `Service_Resource__c` | Assigned technician or field resource. |
| `Auto_Generate_Service__c` | Flag to trigger automatic creation of Work Orders. |

---

## 🔄 Automation Flow
1. Supervisors use **contractServiceScheduler LWC** to create ad-hoc or recurring Work Orders.  
2. **FrequencyHelper** calculates service dates for recurring maintenance plans.  
3. **WorkOrderService** generates Work Orders and Service Appointments automatically.  
4. **ContractMaintenanceScheduler** runs scheduled Apex jobs for multiple contracts to ensure timely task creation.  
5. Technicians view and update their assigned tasks via **Field Service Mobile App**.  
6. Interactive dashboards provide supervisors with task completion and performance metrics.  

---

## 📈 Benefits
- Streamlined maintenance planning for recurring and ad-hoc tasks.  
- Reduced manual effort with automated Work Order generation.  
- Real-time field visibility via mobile integration.  
- Efficient tracking of task completion and technician performance.  

---

## ⚙️ Future Enhancements
- Add predictive maintenance scheduling using AI for optimal resource allocation.  
- Integrate IoT sensors to trigger Work Orders based on real-time field conditions.  
- Enhance dashboards with dynamic charts and KPIs for better decision-making.  
