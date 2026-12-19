# DDT3002 Local Setup (Python, VSCode, Jupyter, pip)

**Installing VS Code is required.** Only Windows and Mac laptops are supported; **Linux is not supported**.

If Anaconda or Miniconda is already installed on your laptop, you can keep it installed and use it in the labs.

Not sure which laptop type you have? Windows: **Settings → System → About → System type** (x64 or ARM). Mac: **Apple menu → About This Mac** (Apple chip or Intel).

## 1. Run the setup file

The setup file installs Python 3.12, VS Code, the Python and Jupyter extensions and the Python packages for the course in one go.

* Windows: download `DDT3002_setup_windows.bat` and double-click it. If "Windows protected your PC" appears, click **More info → Run anyway**.

* Mac: download `DDT3002_setup_mac.sh`, then in Terminal run `bash ~/Downloads/DDT3002_setup_mac.sh` and type your Mac password when asked.

Wait until it says **SETUP FINISHED**.

**If the setup file does not work, follow Steps 2 to 5 instead.**

## 2. Download Python 3.12

Go to https://www.python.org/downloads/release/python-31210/ and download one of these, depending on your laptop:

* Windows (x64): https://www.python.org/ftp/python/3.12.10/python-3.12.10-amd64.exe

* Windows (ARM): https://www.python.org/ftp/python/3.12.10/python-3.12.10-arm64.exe

* macOS: https://www.python.org/ftp/python/3.12.10/python-3.12.10-macos11.pkg

Run the installer. On Windows, **tick "Add python.exe to PATH"** on the first screen.

## 3. Download VS Code

Go to https://code.visualstudio.com/download and download one of these, depending on your laptop:

* Windows (x64): https://code.visualstudio.com/thank-you?dv=win64user&build=stable

* Windows (ARM): https://code.visualstudio.com/thank-you?dv=win32arm64user&build=stable

* macOS: https://code.visualstudio.com/thank-you?dv=osx&build=stable

Run the installer. On a Mac, drag **Visual Studio Code** into **Applications**.

## 4. Install the Python and Jupyter extensions

In VS Code, click the **Extensions** icon on the left, then install **Python** and **Jupyter**, both by Microsoft:

* https://marketplace.visualstudio.com/items?itemName=ms-python.python

* https://marketplace.visualstudio.com/items?itemName=ms-toolsai.jupyter

## 5. Install the Python packages

The main packages we use: ipykernel, numpy, pandas, matplotlib, seaborn, scipy, scikit-learn, statsmodels, nltk, gensim, requests, torch, transformers, jinja2, sentence-transformers, google-genai, python-dotenv.

Install them with pip. Copy the command for your laptop into **Command Prompt** (Windows) or **Terminal** (Mac) and press Enter:

* Windows (x64):
  `"%LOCALAPPDATA%\Programs\Python\Python312\python.exe" -m pip install --user ipykernel==7.4.0 numpy==2.5.5 pandas==3.1.2 matplotlib==3.11.2 seaborn==0.13.2 scipy==1.18.1 scikit-learn==1.10.0 statsmodels==0.15.0 nltk==3.10.4 gensim==4.4.0 requests==2.34.2 torch==2.15.0 transformers==5.27.1 jinja2==3.1.6 sentence-transformers==6.3.0 google-genai==3.12.0 python-dotenv==1.2.4`

* Windows (ARM): run these two, one after the other:
  `"%LOCALAPPDATA%\Programs\Python\Python312-arm64\python.exe" -m pip install --user torch==2.15.0 --index-url https://download.pytorch.org/whl/cpu`
  `"%LOCALAPPDATA%\Programs\Python\Python312-arm64\python.exe" -m pip install --user ipykernel==7.4.0 numpy==2.5.5 pandas==3.1.2 matplotlib==3.11.2 seaborn==0.13.2 scipy==1.18.1 scikit-learn==1.10.0 nltk==3.10.4 requests==2.34.2 transformers==5.27.1 jinja2==3.1.6 sentence-transformers==6.3.0 google-genai==3.12.0 python-dotenv==1.2.4`

* Mac (Apple chip):
  `python3.12 -m pip install --user ipykernel==7.4.0 numpy==2.5.5 pandas==3.1.2 matplotlib==3.11.2 seaborn==0.13.2 scipy==1.18.1 scikit-learn==1.10.0 statsmodels==0.15.0 nltk==3.10.4 gensim==4.4.0 requests==2.34.2 torch==2.15.0 transformers==5.27.1 jinja2==3.1.6 sentence-transformers==6.3.0 google-genai==3.12.0 python-dotenv==1.2.4`

* Mac (Intel):
  `python3.12 -m pip install --user ipykernel==7.4.0 numpy==1.26.4 pandas==3.0.6 matplotlib==3.11.2 seaborn==0.13.2 scipy==1.17.1 scikit-learn==1.10.0 statsmodels==0.15.0 nltk==3.10.4 gensim==4.4.0 requests==2.34.2 torch==2.2.2 transformers==4.57.6 jinja2==3.1.6 sentence-transformers==5.7.0 google-genai==3.12.0 python-dotenv==1.2.4`

**If it fails, email your instructor** with the error message.
