Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FYWrC-0000ui-8D
	for mharc-grub-devel@gnu.org; Tue, 25 Apr 2006 19:22:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FYWrA-0000ty-Df
	for grub-devel@gnu.org; Tue, 25 Apr 2006 19:22:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FYWr9-0000tl-Pn
	for grub-devel@gnu.org; Tue, 25 Apr 2006 19:22:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FYWr9-0000ti-MK
	for grub-devel@gnu.org; Tue, 25 Apr 2006 19:22:07 -0400
Received: from [209.86.89.70] (helo=elasmtp-banded.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52)
	id 1FYWtg-0006Lt-Qx; Tue, 25 Apr 2006 19:24:44 -0400
Received: from [63.246.184.80] (helo=[192.168.0.102])
	by elasmtp-banded.atl.sa.earthlink.net with asmtp (Exim 4.34)
	id 1FYWr7-0002Vh-Bc; Tue, 25 Apr 2006 19:22:05 -0400
In-Reply-To: <E1FYTpn-0003L4-RP@savannah.gnu.org>
References: <E1FYTpn-0003L4-RP@savannah.gnu.org>
Mime-Version: 1.0 (Apple Message framework v623)
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <874382be2f030539710fb978a9f30f03@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 25 Apr 2006 18:22:03 -0500
To: "Yoshinori K. Okuji" <okuji@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79c0b5408084668a99b1810512373c6914350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: grub_machine_set_prefix, --enable-mm-debug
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
X-List-Received-Date: Tue, 25 Apr 2006 23:22:08 -0000

On Apr 25, 2006, at 3:08 PM, Yoshinori K. Okuji wrote:
>
> 	A new machine-specific function "grub_machine_set_prefix" is
> 	defined. This is called after loading modules, so that a prefix
> 	initialization can use modules.

I think you broke grub-emu with this change, because grub-emu uses 
kern/main.c, but nothing provides grub_machine_set_prefix() there.

> 	Also, this change adds an
> 	intensive debugging feature for the memory manager via the
> 	configure option "--enable-mm-debug".

Is there a reason not to use the runtime debugging infrastructure we 
have? Most of that is "intensive" as well...

-Hollis



