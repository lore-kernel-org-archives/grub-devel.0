Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EnGhh-00039Y-Sx
	for mharc-grub-devel@gnu.org; Fri, 16 Dec 2005 09:37:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EnGbi-0001N3-8D
	for grub-devel@gnu.org; Fri, 16 Dec 2005 09:30:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EnGYN-0000L8-2l
	for grub-devel@gnu.org; Fri, 16 Dec 2005 09:27:29 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EnGKm-0004p5-NY
	for grub-devel@gnu.org; Fri, 16 Dec 2005 09:13:22 -0500
Received: from [194.109.24.32] (helo=smtp-vbr12.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EnGND-0005Td-9o
	for grub-devel@gnu.org; Fri, 16 Dec 2005 09:15:51 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr12.xs4all.nl (8.13.3/8.13.3) with ESMTP id jBGECXBK025314
	for <grub-devel@gnu.org>; Fri, 16 Dec 2005 15:12:33 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <247878a1a3ba32e60a89ff5f7a9272ab@penguinppc.org>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Fri, 16 Dec 2005 15:12:33 +0100
In-Reply-To: <247878a1a3ba32e60a89ff5f7a9272ab@penguinppc.org> (Hollis
	Blanchard's message of "Mon, 12 Dec 2005 23:00:15 -0600")
Message-ID: <87slst871q.fsf@xs4all.nl>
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
X-List-Received-Date: Fri, 16 Dec 2005 14:36:55 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> This patch adds a "memory" module, which currently contains two
> commands:
> 	Usage: memdump [address [len]]
> 	Dump the contents of memory.
>
> 	Usage: memset address (value [len] | trap)
> 	Write a 32-bit quantity to memory.
>
> Future commands could include "memload" (load a file into memory) and
> "memsearch" (search for a given value or string in a specified area of
> memory. I haven't needed those yet.

Personally I prefer to call this module `memdebug'.  In that case it
is clear that it is intended for debugging, not for other memory
related commands (which we might need someday, but are not related at
all).

> Comments?

I'd like to do a full review later in the weekend, if possible.

--
Marco



