# Add a second billing counter over the shop network

Keep your main computer as the hub and give each extra till its own ID. Plan a short break for restarting both computers.

## At the main computer

Open **Settings → Network → LAN Sync**. Choose **Main PC (Hub)**. Note its local IP address and port. The default port is 5555. Set a strong shared secret and keep it with the person responsible for the tills.

## At the second counter

Choose **Terminal (Connect to Main)**. Assign a unique ID such as TILL-2. Enter the main computer’s local address and port, then enter the same shared secret.

Select **Test Sync Connection**. Once it succeeds, choose **Save All** and restart both computers. Check that the main computer lists the new terminal before serving customers.

If the test fails, check that both computers are on the same private network and that the address and port match. Keep the service confined to the shop network.

[Read the full CB POS guide](/en/docs/backup-restore/network-and-backup/).
