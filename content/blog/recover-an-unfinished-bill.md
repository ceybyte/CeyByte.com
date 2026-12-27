# How to recover an unfinished bill after a power cut

The till goes dark halfway through a sale. When the computer starts again, check what CB POS saved before you scan the basket a second time.

## Start at the same till

Open CB POS 1.5.0 on the terminal where you started the bill. Each till keeps its own unfinished cart. If CB POS finds one, the **Unfinished Bill Found** window shows the saved time, item count and total.

![The CB POS recovery window showing the saved bill and the choice to continue or discard](/pos/en-recovery.png)

Compare those details with the basket in front of you. If the time is from yesterday or the total looks unfamiliar, ask the previous cashier before discarding anything.

## Continue the sale

1. Choose **Continue** or press **Enter**.
2. Check the last items you scanned. If you remember scanning two packets and the bill shows one, check the quantity before scanning again.
3. Review any discounts and compare the total with what you quoted the customer.

If the power failed during payment, check the receipt history and payment terminal before taking payment again. The recovery prompt tells you about the cart. It cannot confirm whether a card payment went through.

## When to discard a cart

Choose **Discard** only after you have established that nobody needs the unfinished bill. The next prompt asks for confirmation because discarding permanently deletes the saved cart.

If you see **Autosave temporarily unavailable**, check the database connection. Until autosave works again, keep a separate record of any sale you may need to reconstruct.
