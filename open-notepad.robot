*** Settings ***
Library    OperatingSystem
Library    Process

*** Variables ***
${JSON_DIR}       C:\\jhordev\\python\\gp\\robot-introduction-local\\json
${JSON_FILE}      ${JSON_DIR}\\device-energy-counter.json
${JSON_CONTENT}   {
...    "device_id": "ECM-2026-001",
...    "model": "SmartEnergyCounter X4",
...    "manufacturer": "EnerTech Solutions",
...    "location": {
...        "building": "Factory A",
...        "floor": 2,
...        "room": "Electrical Control Room"
...    },
...    "specifications": {
...        "voltage_range": "110-400V",
...        "current_range": "0-100A",
...        "frequency": "50/60Hz",
...        "accuracy_class": "Class 1",
...        "communication": ["Modbus RTU", "RS485", "LoRaWAN"]
...    },
...    "measurements": {
...        "timestamp": "2026-06-09T15:13:00Z",
...        "voltage": 231.4,
...        "current": 12.7,
...        "active_power_kw": 2.94,
...        "reactive_power_kvar": 0.41,
...        "apparent_power_kva": 3.02,
...        "power_factor": 0.97,
...        "energy_consumption_kwh": {
...            "today": 18.4,
...            "month": 412.7,
...            "total": 58291.3
...        }
...    },
...    "status": {
...        "online": true,
...        "last_maintenance": "2026-04-12",
...        "alerts": []
...       }
...  }

*** Test Cases ***
Open Notepad++
    [Documentation]    Opens Notepad++ on Windows
    [Tags]             windows    smoke
    [Teardown]         Terminate All Processes
    Start Process      C:\\Program Files\\Notepad++\\notepad++.exe
    Sleep              2s
    Process Should Be Running

Create Energy Counter JSON File
    [Documentation]    Creates the json directory if needed and writes the device JSON file
    [Tags]             windows    json
    Create Directory      ${JSON_DIR}
    Create File           ${JSON_FILE}    ${JSON_CONTENT}
    File Should Exist     ${JSON_FILE}
    Log                   JSON file created at: ${JSON_FILE}
    ${written}=           Get File    ${JSON_FILE}
    Log                   ${written}

Open JSON File With Notepad++
    [Documentation]    Fails if the JSON file does not exist, then opens it with Notepad++
    [Tags]             windows    json    notepad
    [Teardown]         Terminate All Processes
    File Should Exist     ${JSON_FILE}
    ...    msg=JSON file not found at ${JSON_FILE} — run 'Create Energy Counter JSON File' first
    Log                   JSON file confirmed at: ${JSON_FILE}
    Start Process         C:\\Program Files\\Notepad++\\notepad++.exe    ${JSON_FILE}
    Sleep                 2s
    Process Should Be Running