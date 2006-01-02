Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EtTFk-00064W-P7
	for mharc-grub-devel@gnu.org; Mon, 02 Jan 2006 12:13:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EtTFh-000639-Jw
	for grub-devel@gnu.org; Mon, 02 Jan 2006 12:13:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EtTFe-00061A-Iw
	for grub-devel@gnu.org; Mon, 02 Jan 2006 12:13:44 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EtTFd-00060c-J1
	for grub-devel@gnu.org; Mon, 02 Jan 2006 12:13:41 -0500
Received: from [194.109.24.26] (helo=smtp-vbr6.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EtTGi-0001DP-E9
	for grub-devel@gnu.org; Mon, 02 Jan 2006 12:14:48 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr6.xs4all.nl (8.13.3/8.13.3) with ESMTP id k02HBxk2026350
	for <grub-devel@gnu.org>; Mon, 2 Jan 2006 18:11:59 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <247878a1a3ba32e60a89ff5f7a9272ab@penguinppc.org>
	<87slst871q.fsf@xs4all.nl>
	<a564c1d26ef2b0298483ba6952786faf@penguinppc.org>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Mon, 02 Jan 2006 18:11:59 +0100
In-Reply-To: <a564c1d26ef2b0298483ba6952786faf@penguinppc.org> (Hollis
	Blanchard's message of "Sat, 31 Dec 2005 11:10:36 -0600")
Message-ID: <87mzie5zc0.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: [patch] memory commands
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 02 Jan 2006 17:13:46 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

>> Personally I prefer to call this module `memdebug'.  In that case it
>> is clear that it is intended for debugging, not for other memory
>> related commands (which we might need someday, but are not related at
>> all).
>>
>>> Comments?
>>
>> I'd like to do a full review later in the weekend, if possible.
>
> Here is the patch with the module renamed to "memdebug".

Cool, thanks :)

> +2005-12-12  Hollis Blanchard  <hollis@penguinppc.org>
> +
> +	* commands/memdebug.c: New file.

> +	* kern/powerpc/misc.c: Likewise.
> +	* include/grub/powerpc/misc.h: Likewise.
> +	* include/grub/i386/misc.h: Likewise.
> +	* include/grub/sparc64/misc.h: Likewise.

Why don't you use trap.[ch]?  Calling it misc is a bit too generic I
think, and I'm afraid everyone put everything in it.


> +  grub_register_command ("memset", grub_cmd_memset, GRUB_COMMAND_FLAG_BOTH,
> +			 "memset address (value [len] | trap)",
> +			 "Write a 32-bit quantity to memory.", 0);

This syntax is a bit unusual, I think (for a GNU program).  Mainly
because it has quite some conditional parameters.  How about:

memset --value=len

or:

memset --trap

Can you please explain what this command does?  To be honest I don't
really understand it immediately from the sourcecode. ;-)

--
Marco



