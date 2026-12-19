# My HP printer was connected to Wi-Fi but wouldn’t print from Windows

**HP DeskJet 4200 Series · Windows 11 · December 18, 2026**

The HP app showed that my printer was connected, but I kept getting an error when I tried to print a test page from Windows.

## What I tried

1. I checked the Wi-Fi connection and made sure there were no old print jobs waiting.
2. I restarted the Windows service that manages print jobs. I still got the same error.
3. I used the HP app to print a page showing the printer’s network settings. It printed successfully. That gave me a clue that the problem might be in the way Windows was set up to use the printer.
4. I removed the printer from Windows and added it again. Windows picked the same settings, and printing still failed.
5. I found the printer’s address on my Wi-Fi network and used PowerShell to check whether my laptop could reach it. It could.

## How I got the test page to print

I added the printer to Windows again. This time, I entered its network address myself and selected the HP software for my model. I named the new connection **HP DeskJet 4200 Direct**. The printer was still wireless.

**The Windows test page printed successfully.** I made the new connection my default printer, but Chrome still had the old one selected. I had to choose the new one in Chrome too.

## What I learned

Next time, I’ll check which printer the app is using before I change any settings. I also learned that changing two things at once makes it hard to tell which one fixed the problem. In this case, I changed both the connection and the printer software.

My last step is to confirm that a regular document prints from Chrome.
