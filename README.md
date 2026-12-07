# Save Garage iOS companion (unofficial)
This is a WebKit client, not the save editor engine. Original Save Garage: https://github.com/NotHGM/save-garage

Windows PC: install Python 3.10+ and download source from the original repository. From its root in Command Prompt:
```
ipconfig
py -m venv .venv
.venv\Scripts\python -m pip install -r requirements.txt
.venv\Scripts\python engine\main.py --host YOUR_PC_IPV4 --port 7283
```
Replace YOUR_PC_IPV4 with the PC's actual IPv4. Allow required connections on trusted private network only, never expose the port to the internet. Test http://YOUR_PC_IPV4:7283 in iPhone Safari before using this app. Follow https://savegarage.dev/guides/how-to-use for pairing and backups. Do not delete original saves until backup is verified. Some firmware has send-back issues.

Upload files preserving paths including .github/workflows/build.yml. Actions > Build unsigned IPA > Run workflow > Artifacts. Import unsigned IPA into LiveContainer. Build and runtime have not been tested. Browser file downloads and external sign-in may need Safari or the PC.
