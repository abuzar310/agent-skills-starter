# Apktool on this Windows PC

Needs **Java 8+**. Check: `java -version`. If missing, install a JDK (Temurin/Oracle) and reopen the terminal.

Official steps: https://apktool.org/docs/install

## Install (do not require C:\Windows)

1. Download the latest `apktool` jar from the [GitHub releases](https://github.com/iBotPeaches/Apktool/releases) (or the Bitbucket downloads mirror on apktool.org).
2. Download `apktool.bat` from the Apktool install page (Windows wrapper).
3. Rename the jar to `apktool.jar`.
4. Put `apktool.jar` and `apktool.bat` in a folder the user owns, e.g. `D:\zaru verce\tools\apktool\`.
5. Add that folder to the User PATH.
6. New terminal: `apktool --version`

If the wrapper is missing, this still works:

```powershell
java -jar "D:\zaru verce\tools\apktool\apktool.jar" --version
```

Windows is case-insensitive; keep resource names consistent when editing.

## Signing (own apps only)

After `apktool b`, sign with the user's keystore via Android build-tools `apksigner`. Do not commit keystores or passwords. Do not sign as another publisher.
