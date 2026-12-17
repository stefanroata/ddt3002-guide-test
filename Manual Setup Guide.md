# DDT3002 Local Setup (Python, VS Code)

The final exam runs on your own laptop in VS Code, without Google Colab. **Installing VS Code is required.** Only Windows and Mac laptops are supported; **Linux is not supported**.

If Anaconda or Miniconda is already installed on your laptop, you can keep it installed and use it in the labs.

Not sure which laptop type you have? Windows: **Settings → System → About → System type** (x64 or ARM). Mac: **Apple menu → About This Mac** (Apple chip or Intel).

## 1. Download Python 3.12

Go to https://www.python.org/downloads/release/python-31210/ and download one of these, depending on your laptop:

* Windows (x64): https://www.python.org/ftp/python/3.12.10/python-3.12.10-amd64.exe
* Windows (ARM): https://www.python.org/ftp/python/3.12.10/python-3.12.10-arm64.exe
* macOS: https://www.python.org/ftp/python/3.12.10/python-3.12.10-macos11.pkg

Run the installer. On Windows, **tick "Add python.exe to PATH"** on the first screen.

## 2. Download VS Code

Go to https://code.visualstudio.com/download and download one of these, depending on your laptop:

* Windows (x64): https://code.visualstudio.com/thank-you?dv=win64user&build=stable
* Windows (ARM): https://code.visualstudio.com/thank-you?dv=win32arm64user&build=stable
* macOS: https://code.visualstudio.com/thank-you?dv=osx&build=stable

Run the installer. On a Mac, drag **Visual Studio Code** into **Applications**.

## 3. Install the Python and Jupyter extensions

In VS Code, click the **Extensions** icon on the left, then install **Python** and **Jupyter**, both by Microsoft:

* https://marketplace.visualstudio.com/items?itemName=ms-python.python
* https://marketplace.visualstudio.com/items?itemName=ms-toolsai.jupyter

## 4. Install the Python packages

The main packages we use: ipykernel, numpy, pandas, matplotlib, seaborn, scipy, scikit-learn, statsmodels, nltk, gensim, requests, tensorflow, torch, transformers, jinja2, sentence-transformers.

Install them with pip. Copy the command for your laptop into **Command Prompt** (Windows) or **Terminal** (Mac) and press Enter:

* Windows (x64):
  `"%LOCALAPPDATA%\Programs\Python\Python312\python.exe" -m pip install --user ipykernel numpy pandas matplotlib seaborn scipy scikit-learn statsmodels nltk gensim requests tensorflow torch "transformers>=4.56" "jinja2>=3.1.6" sentence-transformers`
* Windows (ARM): run these two, one after the other:
  `"%LOCALAPPDATA%\Programs\Python\Python312-arm64\python.exe" -m pip install --user torch --index-url https://download.pytorch.org/whl/cpu`
  `"%LOCALAPPDATA%\Programs\Python\Python312-arm64\python.exe" -m pip install --user ipykernel numpy pandas matplotlib seaborn scipy scikit-learn nltk requests "transformers>=4.56" "jinja2>=3.1.6" sentence-transformers`
* Mac (Apple chip):
  `python3.12 -m pip install --user ipykernel numpy pandas matplotlib seaborn scipy scikit-learn statsmodels nltk gensim requests tensorflow torch "transformers>=4.56" "jinja2>=3.1.6" sentence-transformers`
* Mac (Intel):
  `python3.12 -m pip install --user ipykernel "numpy<2" pandas matplotlib seaborn scipy scikit-learn statsmodels nltk gensim requests tensorflow torch "transformers>=4.56,<5" "jinja2>=3.1.6" sentence-transformers`

**If it fails, email your instructor** with the error message.

## 5. Backup option: the setup file

Use this **only if Steps 1 to 4 do not work**. It installs everything above by itself.

* Windows: double-click `DDT3002_setup_windows.bat`. If "Windows protected your PC" appears, click **More info → Run anyway**.
* Mac: in Terminal, run `bash ~/Downloads/DDT3002_setup_mac.sh` and type your Mac password when asked.

Wait until it says **SETUP FINISHED**.
