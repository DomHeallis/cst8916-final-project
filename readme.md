## Main Documentation

- **Name:** Dom Heallis
- **Student ID:** 040728287
- **Course:** CST8916 - Fall 2025

## CST8916 Final project - Rideau Canal Sensor Simulation

### 1. Brief Description

This project implements everything we've learned in class as a real-time monitoring system for the Rideau Canal using simulated IoT sensors and Azure cloud services. The system collects data from three locations along the canal (Dow’s Lake, Fifth Avenue, and NAC). Sensor data is streamed through Azure IoT Hub and processed in real time using Azure Stream Analytics with five-minute aggregation windows. The processed data is stored in Azure Cosmos DB and archived in Azure Blob Storage for analysis. A web-based dashboard deployed on Azure App Service displays live conditions, safety status indicators, and historical trends to let us know if it's safe, should we be cautious, or its dangerous.

### 3. Scenario Overview

### Problem Statement:
The Rideau Canal requires continuous monitoring of ice and weather conditions to ensure public safety. Automated system is needed to collect, process, and visualize ice condition data in near real time to let skaters know if it's safe, to be cautious, or its too dangerous to be out there.

### System Objectives:
The objective of this system is to design a real-time monitoring solution using Azure services. The system aims to:

- Simulate IoT sensors at multiple locations along the Rideau Canal
- Stream sensor data in real time
- Analyze data using time processing windows
- Determine safety status based on ice thickness and surface temperature
- Store recent and historical data efficiently to use for querying and analysis
- Show information gathered using a  live web dashboard that visualizes current conditions and trends

- Give condition recommendation, like safe, cautious, dangerous

### 4. System Architecture

### Data flow explanation:
IoT sensor data is simulated using Python scripts that represent three locations along the Rideau Canal. These sensors send data to Azure IoT Hub, which acts as the main information point. The data is then streamed into Azure Stream Analytics, where it is processed in 5-minute tumbling windows to calculate averages, minimums, maximums, and a safety status for each location. The aggregated results are stored in Azure Cosmos DB for access by the dashboard and also archived in Azure Blob Storage for historical records. The web dashboard, that we hosted on Azure App Service, queries Cosmos DB and displays real-time conditions and weather info to the public.

### Azure Services Used
- Azure IoT Hub – takes in telemetry from simulated IoT sensors
- Azure Stream Analytics – Processes and aggregates live data streams
- Azure Cosmos DB – Stores aggregated data for real-time dashboard queries
- Azure Blob Storage – Archives historical aggregation data
- Azure App Service – Hosts the web dashboard and backend APIs

### Implementation Overview

IoT Sensor Simulation
A sensor simulator was created to generate ice and environmental telemetry for three canal locations and send the data to Azure IoT Hub.
(Repository: rideau-canal-sensor-simulation)

Azure IoT Hub Configuration
Azure IoT Hub was configured with three registered devices, each representing a sensor location, to take data from the simulations.

Azure Stream Analytics Job
A Stream Analytics job processes the telemetry data from IoT Hub using 5-minute tumbling windows to get metrics and determine a safety status for each location.
(Query provided in stream-analytics/query.sql)

Azure Cosmos DB Setup
Results from Stream Analytics are stored as JSON documents in a Cosmos DB container partitioned by location to support dashboard queries that we configured.

Azure Blob Storage Configuration
Stream Analytics also outputs aggregated data to Azure Blob Storage, providing historical monitoring data.

Web Dashboard
Retrieves live and historical data from Cosmos DB and visualizes canal conditions and safety status.
(Repository: 25F_CST8916_Final_Project_Web-Dashboard)

Azure App Service Deployment
The web dashboard and backend API were deployed to Azure App Service using GitHub

### 6. Repository Links

Link to sensor simulation repository
https://github.com/DomHeallis/rideau-canal-sensor-simulation/tree/dev

Link to web dashboard repository
https://github.com/DomHeallis/25F_CST8916_Final_Project_Web-Dashboard

Link to live dashboard deployment
https://domwebapp-bjbnhkdygkhhf2cb.canadacentral-01.azurewebsites.net/

### 7. Video Demo
https://youtu.be/WUPTwE5ofi4

### 8. Setup Instructions

Prerequisites

- Azure subscription
- Python installed locally
- Node.js and npm
- A GitHub account for repository access and deployments

High-Level Setup Steps

- Create Azure resources including IoT Hub, Stream Analytics, Cosmos DB, Blob Storage, and App Service.
- Configure and run the IoT sensor simulation to send telemetry to Azure IoT Hub. Get all the connection keys from your services, and implement them in your server.js, and python scripts.
- Deploy the Stream Analytics job to process incoming telemetry and output aggregated results to Cosmos DB  and Blob Storage.
- Deploy the web dashboard backend and frontend to Azure App Service using GitHub Actions.
- Access the live dashboard via the App Service URL to view real-time and historical canal conditions

### 9. Results and Analysis

![alt text](image.png)

### Data Analysis

Aggregated telemetry data is processed in 5-minute windows, producing thickness of the ice, surface temperature, and snow at the 3 locations. Based on these aggregations, the system correctly classifies conditions as Safe, Caution, or Unsafe, demonstrating accurate real-time analytics.

### System Performance Observations

Stream Analytics windowing introduces predictable update intervals that we said, the dashboard updates every 10 seconds, and the data comes in every 5 minutes. This results in stable dashboard performance without excessive data refresh or query load.

### Challenges and Solutions

I had an issue where the time was behind by 3 hours, i then checked the query in the server.js for api/all, api/latest, api/history and i wasn't getting the correct rows from the db. I fixed it, waiting the 5 minute tumbling window, and voila it was fixed.

### 11. AI Tools disclosure

I had ChatGPT help me with my query, like I said previously, the time was not synced on the dashboard. It was stuck at an 1 hour time frame. I also had to use it to  create a python script that uses all 3 other python files that I have for the sensors because I couldn't get the connection strings of all 3 sensors to work on 1 file. Also, to structure the wording for the readme's. 

### 12. References

Azure iot device, azure stream analytics, @azure/cosmos, express.js, chart.js, dotenv

Your week 11 video tutorial (thank you)
https://brightspace.algonquincollege.com/d2l/le/content/825152/viewContent/12151670/View