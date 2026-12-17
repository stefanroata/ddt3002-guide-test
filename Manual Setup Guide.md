# DDT3002 Local Setup (Python, VS Code)

The final exam runs on your own laptop in VS Code, without Google Colab. **Installing VS Code is required.** Only Windows and Mac laptops are supported; **Linux is not supported**.

If Anaconda or Miniconda is already installed on your laptop, you can keep it installed and use it in the labs.

Not sure which laptop type you have? Windows: **Settings → System → About → System type** (x64 or ARM). Mac: **Apple menu → About This Mac** (Apple chip or Intel).

## 1. Download Python 3.12

Go to https://www.python.org/downloads/release/python-31210/ and download one of these, depending on your laptop:

* Windows (x64):
  `"%LOCALAPPDATA%\Programs\Python\Python312\python.exe" -m pip install --user ipykernel==7.4.0 numpy==2.5.5 pandas==3.1.2 matplotlib==3.11.2 seaborn==0.13.2 scipy==1.18.1 scikit-learn==1.10.0 statsmodels==0.15.0 nltk==3.10.4 gensim==4.4.0 requests==2.34.2 torch==2.15.0 transformers==5.27.1 jinja2==3.1.6 sentence-transformers==6.3.0`
* Windows (ARM): run these two, one after the other:
  `"%LOCALAPPDATA%\Programs\Python\Python312-arm64\python.exe" -m pip install --user torch==2.15.0 --index-url https://download.pytorch.org/whl/cpu`
  `"%LOCALAPPDATA%\Programs\Python\Python312-arm64\python.exe" -m pip install --user ipykernel==7.4.0 numpy==2.5.5 pandas==3.1.2 matplotlib==3.11.2 seaborn==0.13.2 scipy==1.18.1 scikit-learn==1.10.0 nltk==3.10.4 requests==2.34.2 transformers==5.27.1 jinja2==3.1.6 sentence-transformers==6.3.0`
* Mac (Apple chip):
  `python3.12 -m pip install --user ipykernel==7.4.0 numpy==2.5.5 pandas==3.1.2 matplotlib==3.11.2 seaborn==0.13.2 scipy==1.18.1 scikit-learn==1.10.0 statsmodels==0.15.0 nltk==3.10.4 gensim==4.4.0 requests==2.34.2 torch==2.15.0 transformers==5.27.1 jinja2==3.1.6 sentence-transformers==6.3.0`
* Mac (Intel):
  `python3.12 -m pip install --user ipykernel==7.4.0 numpy==1.26.4 pandas==3.0.6 matplotlib==3.11.2 seaborn==0.13.2 scipy==1.17.1 scikit-learn==1.10.0 statsmodels==0.15.0 nltk==3.10.4 gensim==4.4.0 requests==2.34.2 torch==2.2.2 transformers==4.57.6 jinja2==3.1.6 sentence-transformers==5.7.0`

**If it fails, email your instructor** with the error message.

## 5. Backup option: the setup file

Use this **only if Steps 1 to 4 do not work**. It installs everything above by itself.

* Windows: double-click `DDT3002_setup_windows.bat`. If "Windows protected your PC" appears, click **More info → Run anyway**.
* Mac: in Terminal, run `bash ~/Downloads/DDT3002_setup_mac.sh` and type your Mac password when asked.

Wait until it says **SETUP FINISHED**.
