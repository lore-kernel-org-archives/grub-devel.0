Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ICccF-0000kY-1A
	for mharc-grub-devel@gnu.org; Sun, 22 Jul 2007 10:40:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ICccD-0000kP-O9
	for grub-devel@gnu.org; Sun, 22 Jul 2007 10:40:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ICccC-0000kD-9h
	for grub-devel@gnu.org; Sun, 22 Jul 2007 10:40:57 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ICccC-0000kA-7C
	for grub-devel@gnu.org; Sun, 22 Jul 2007 10:40:56 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>)
	id 1ICccB-0003bX-4W; Sun, 22 Jul 2007 10:40:55 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1ICcc8-0002qJ-CD; Sun, 22 Jul 2007 16:40:53 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1ICces-0005oK-3p; Sun, 22 Jul 2007 16:43:42 +0200
Date: Sun, 22 Jul 2007 16:43:41 +0200
From: Robert Millan <rmh@aybabtu.com>
To: Thomas Schwinge <tschwinge@gnu.org>
Message-ID: <20070722144341.GA21944@aragorn>
References: <200707042140.15118.okuji@enbug.org>
	<200707141502.52528.okuji@enbug.org>
	<200707220138.31276.okuji@enbug.org>
	<20070722080434.GA5972@aragorn>
	<20070722135611.GM25744@fencepost.gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20070722135611.GM25744@fencepost.gnu.org>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	Sam Morris <sam@robots.org.uk>
Subject: grub 1.96 (Re: GPL version 3)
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
X-List-Received-Date: Sun, 22 Jul 2007 14:40:57 -0000

On Sun, Jul 22, 2007 at 03:56:12PM +0200, Thomas Schwinge wrote:
> Hello!
> 
> On Sun, Jul 22, 2007 at 10:04:34AM +0200, Robert Millan wrote:
> > On Sun, Jul 22, 2007 at 01:38:30AM +0200, Yoshinori K. Okuji wrote:
> > > will make a new release in next weekend, if everything looks good.
> > 
> > I don't think we're ready.  There are serious outstanding issues on LVM and
> > powerpc-ieee1275 systems (including Macs).  See the previous threads for
> > details.
> 
> Perhaps enough other improvements warrant a new release nevertheless?  (I
> don't know.)

Actually, these are both regressions from 1.95 :-/

  - LVM has at least one regression.  I introduced it in:

2007-05-07  Robert Millan  <rmh@aybabtu.com>

	* util/i386/pc/grub-probe.c: Add `grub-probe -t partmap' parameter to
	determine partition map module.
	* util/i386/pc/grub-install.in: Use this feature to decide which
	partition module to load, instead of hardcoding pc and gpt.

    Sam Morris has been working on it.  Not sure what the current status is.

  - powerpc-ieee1275 is broken on pegasos and (some?) powermacs, as of:

2007-02-21  Hollis Blanchard  <hollis@penguinppc.org>

	* kern/powerpc/ieee1275/init.c (HEAP_SIZE): Removed.
	(HEAP_LIMIT): New macro.
	(grub_claim_heap): Claim memory up to `heaplimit'.

2007-02-21  Hollis Blanchard  <hollis@penguinppc.org>

	* conf/powerpc-ieee1275.rmk (kernel_elf_LDFLAGS): Link at 64KB.
	* kern/powerpc/ieee1275/init.c (_end): Add declaration.
	(_start): Likewise.
	(grub_arch_modules_addr): Return address after `_end'.
	* util/powerpc/ieee1275/grub-mkimage.c: Include grub/misc.h.
	(load_modules): Use new parameter as `p_paddr' and `p_vaddr'.
	(add_segments): Calculate `_end' from phdr size and location.
	(ALIGN_UP): Moved to ...
	* include/grub/misc.h: here.
	* include/grub/powerpc/ieee1275/kernel.h (GRUB_IEEE1275_MOD_ALIGN):
	New macro.
	(GRUB_IEEE1275_MODULE_BASE): Removed.

    I gave a try at debugging this with Hollis' assisstance.  Check the
    corresponding thread for current status.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


