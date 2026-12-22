# Bill Pay Dashboard for Linux

## Install
1. Open a terminal in this folder.
2. Run `bash install.sh`
3. Open **Activities**, type **Bill Pay**, and open it. Right-click the icon in the dash and pick **Pin to Dash** to keep it there.

## Keeping it up to date
- **Budget:** in Proton Sheets, use File > Download > Microsoft Excel (.xlsx). Leave it in Downloads, and keep "budget" in the file name.
- **Rocket Money:** on rocketmoney.com, go to Transactions and export to CSV. Leave it in Downloads.

The dashboard picks up the newest of each by itself, checking every 30 seconds and whenever you switch back to the window. You can still use the Load buttons to pick a file by hand.

## Adding expenses and debts
Use **+ Add expense** or **+ Add debt** at the top of the Overview. Expenses can repeat monthly or happen once. Edit or remove them on the Setup tab. They're saved on this computer and stay when a new budget file loads. If your sheet later has a row with the same name, the sheet's row is used so nothing counts twice.

## Left over
The **Left over** card on the Overview takes your projected paycheck and subtracts every bill, living expense and debt payment from that payday until the next one, including ones you added in the app. Debts your parents pay are left out. Planned savings are shown on their own line. The monthly paycheck comes from your budget sheet. Type a new amount and press **Recalculate** to rerun the numbers with it; **Use sheet amount** puts it back.

## Colors
Each kind of money has one color on every tab: blue for bills, orange for living expenses, pink for debts, purple for savings, and green for paydays and money left over. Cards that mix several kinds have a gray header.

## Changing the folders it checks
Edit `~/.config/bill-pay-dashboard/config.json`. It checks `~/Downloads` and `~/Documents/Budget` by default.

## Privacy
Everything runs on this computer. The dashboard is only reachable from this machine (127.0.0.1:8765), and nothing is uploaded.

## Window type
If WebKitGTK is installed, it opens in its own native GNOME window. If not, it uses Chromium, Chrome, Brave or Edge in app mode, which also gives a window with no tabs or address bar. `install.sh` tells you which one you'll get. The same steps work on KDE.

If the native window crashes, it reloads itself, then restarts without graphics acceleration, then opens in a browser window. If it opens blank, run `~/.local/bin/bill-pay-dashboard --safe`. The browser window keeps its own saved data, so entries added in the native window don't show there.

## Remove
Run `bash uninstall.sh`

## Updates
Each time you open the app it checks GitHub (mrshmonke/bill-pay-dashboard) for a newer version and installs it before the window opens. Offline, or if anything goes wrong, it opens the version you already have. Your settings, check-offs and loaded files are kept.
- If the repo is private, sign this PC in to GitHub once with `gh auth login`.
- To turn updates off, set `"auto_update": false` in `~/.config/bill-pay-dashboard/config.json`.
