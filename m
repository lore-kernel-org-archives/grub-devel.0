Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I5TCL-0008SM-US
	for mharc-grub-devel@gnu.org; Mon, 02 Jul 2007 17:12:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I5TCL-0008RN-6p
	for grub-devel@gnu.org; Mon, 02 Jul 2007 17:12:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I5TCJ-0008OE-KY
	for grub-devel@gnu.org; Mon, 02 Jul 2007 17:12:40 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I5TCJ-0008Nz-FA
	for grub-devel@gnu.org; Mon, 02 Jul 2007 17:12:39 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1I5TCJ-0003Wg-5A
	for grub-devel@gnu.org; Mon, 02 Jul 2007 17:12:39 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1I5TCH-00045m-Rs
	for grub-devel@gnu.org; Mon, 02 Jul 2007 23:12:38 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1I5TDn-00022p-Td
	for grub-devel@gnu.org; Mon, 02 Jul 2007 23:14:11 +0200
Date: Mon, 2 Jul 2007 23:14:11 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20070702211411.GA7797@aragorn>
References: <20070702181635.GA23110@aragorn>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20070702181635.GA23110@aragorn>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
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
X-List-Received-Date: Mon, 02 Jul 2007 21:12:41 -0000

On Mon, Jul 02, 2007 at 08:16:35PM +0200, Robert Millan wrote:
> 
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

Btw, splitting the commits doesn't help.  In-between version fails differently,
and just reverting one of them in any later version doesn't solve the problem.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


