Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I67ZI-0002Dc-Om
	for mharc-grub-devel@gnu.org; Wed, 04 Jul 2007 12:19:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I67ZG-0002DW-9Q
	for grub-devel@gnu.org; Wed, 04 Jul 2007 12:19:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I67ZE-0002DK-TP
	for grub-devel@gnu.org; Wed, 04 Jul 2007 12:19:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I67ZE-0002DH-Pj
	for grub-devel@gnu.org; Wed, 04 Jul 2007 12:19:00 -0400
Received: from pop-altamira.atl.sa.earthlink.net ([207.69.195.62])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hollis@penguinppc.org>) id 1I67ZE-0006po-GU
	for grub-devel@gnu.org; Wed, 04 Jul 2007 12:19:00 -0400
Received: from user-0vvdafg.cable.mindspring.com ([63.246.169.240]
	helo=[192.168.0.2])
	by pop-altamira.atl.sa.earthlink.net with esmtp (Exim 3.36 #1)
	id 1I67ZC-0003rm-00; Wed, 04 Jul 2007 12:18:58 -0400
From: Hollis Blanchard <hollis@penguinppc.org>
To: Robert Millan <rmh@aybabtu.com>
In-Reply-To: <20070702181635.GA23110@aragorn>
References: <20070702181635.GA23110@aragorn>
Content-Type: text/plain
Date: Wed, 04 Jul 2007 11:18:57 -0500
Message-Id: <1183565937.7721.41.camel@diesel>
Mime-Version: 1.0
X-Mailer: Evolution 2.8.3 (2.8.3-2.fc6) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: Solaris 8 (1)
Cc: grub-devel@gnu.org
Subject: Re: another regression on Efika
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
X-List-Received-Date: Wed, 04 Jul 2007 16:19:03 -0000

On Mon, 2007-07-02 at 20:16 +0200, Robert Millan wrote:
> Hi,
> 
> I spotted another regression, caused by the following commits:
> 
> 2007-02-21  Hollis Blanchard  <hollis@penguinppc.org>
> 
> 	* kern/powerpc/ieee1275/init.c (HEAP_SIZE): Removed.
> 	(HEAP_LIMIT): New macro.
> 	(grub_claim_heap): Claim memory up to `heaplimit'.
> 
> 2007-02-21  Hollis Blanchard  <hollis@penguinppc.org>
> 
> 	* conf/powerpc-ieee1275.rmk (kernel_elf_LDFLAGS): Link at 64KB.
> 	* kern/powerpc/ieee1275/init.c (_end): Add declaration.
> 	(_start): Likewise.
> 	(grub_arch_modules_addr): Return address after `_end'.
> 	* util/powerpc/ieee1275/grub-mkimage.c: Include grub/misc.h.
> 	(load_modules): Use new parameter as `p_paddr' and `p_vaddr'.
> 	(add_segments): Calculate `_end' from phdr size and location.
> 	(ALIGN_UP): Moved to ...
> 	* include/grub/misc.h: here.
> 	* include/grub/powerpc/ieee1275/kernel.h (GRUB_IEEE1275_MOD_ALIGN):
> 	New macro.
> 	(GRUB_IEEE1275_MODULE_BASE): Removed.
> 
> They move GRUB from being able to initialise and fire up the menu (although
> still unable to access disks), to abort with:
> 
>   kern/mm.c:  grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of memory");

This is probably because grub_mm_init_region() was never called, or
wasn't called enough.

> Unfortunately my limited expertise doesn't let me figure out what these changes
> are doing.  I'm attaching a reverse diff of the commit, such that when applied
> to HEAD makes GRUB work again (verified) [1].  Perhaps someone can make sense
> of it.

This problem could be caused by firmware presenting an
incorrect /memory/available property. I would instrument
grub_available_iterate() and heap_init() to confirm.

That property lists unclaimed areas of memory, which are free for us to
use as heap. The memory used for firmware itself (including exception
handlers at 0), and the memory used by the loaded ELF file (GRUB), are
missing from /memory/available, so we know not to try to use those
regions for the heap.

If that is in fact the problem (which wouldn't surprise me given this
particular firmware's track record), then we'll have to add some
hardcoded hack particularly for Efika in grub_machine_init(), bypassing
the more general code we have now.

-Hollis



