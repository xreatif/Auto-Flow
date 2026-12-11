# Auto Flow
PowerShell script to: **copy → paste → Enter** prompts per line, with adjustable intervals.
>Used to automatically send multiple prompts to **Google Flow** or other websites

## Folder structure
```
AutoFlow/
├── AutoFlow.ps1
├── Prompt.txt
└── README.md
```

## Prompt.txt format
One prompt per line, with no blank lines in between:
```
Prompt: <isi prompt> | Negative Prompt: <isi negative prompt>
```

Important rules:
- The format of `Prompt.txt` must be as above!, or edit `AutoFlow.ps1` to customize your own format.
- Each prompt must be on **one line**. If it is split into two lines, it will be sent as two separate prompts.
- Blank lines will be skipped automatically.
- Save the file with **UTF-8** encoding.

## How to use
1. Place `AutoFlow.ps1` and `Prompt.txt` in the same folder.
2. Open CMD and navigate to that folder:
```
cd C:\AutoFlow
```
3. Run:
```
powershell -ExecutionPolicy Bypass -File AutoFlow.ps1
```
4. During the 5-second countdown, **click the prompt box in Google Flow**.
5. Let it run. Do not click or type in any other windows.

## Continuing from a specific prompt
For example, starting from prompt number 12:
```
powershell -ExecutionPolicy Bypass -File AutoFlow.ps1 -Start 12
```

## Changing the delay between prompts
Open `AutoFlow.ps1`, then change the values ​​in the settings section:
```powershell
$delay = 7    # detik
```

## Stopping the script
Close the CMD window, or switch to CMD with Alt+Tab and then press `Ctrl+C`.
