# robot-introduction-local

## Installation

python -m venv .venv

.venv\Scripts\Activate.ps1

python -m pip install --upgrade pip

pip install robotframework

## Run Test

### Run all Test Cases
robot --outputdir results <robot-file-name>.robot

### Run Specific Test Cases
robot --test "<name of test case>" --outputdir results open-notepad.robot