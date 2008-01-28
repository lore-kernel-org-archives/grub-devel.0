Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJXlY-00082E-Ki
	for mharc-grub-devel@gnu.org; Mon, 28 Jan 2008 12:27:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJXlW-0007zx-Oo
	for grub-devel@gnu.org; Mon, 28 Jan 2008 12:27:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJXlU-0007z3-J9
	for grub-devel@gnu.org; Mon, 28 Jan 2008 12:27:25 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJXlU-0007yn-EX
	for grub-devel@gnu.org; Mon, 28 Jan 2008 12:27:24 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JJXlU-0004Qh-NK
	for grub-devel@gnu.org; Mon, 28 Jan 2008 12:27:24 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JJXlR-00086M-OP
	for grub-devel@gnu.org; Mon, 28 Jan 2008 18:27:23 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JJXju-0004ab-2s
	for grub-devel@gnu.org; Mon, 28 Jan 2008 18:25:46 +0100
Date: Mon, 28 Jan 2008 18:25:46 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080128172546.GA17624@thorin>
References: <87prvmm4i2.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87prvmm4i2.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: PCI support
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
X-List-Received-Date: Mon, 28 Jan 2008 17:27:27 -0000

On Mon, Jan 28, 2008 at 03:03:33PM +0100, Marco Gerards wrote:
> 
> I wanted to wait with this patch until the ATA driver is adapted.  But
> I won't have time for that this week.  So I can better get this
> committed and people working on this ;-).  There is some code for ATA,
> but it was not tested yet.  The main problem here is qemu.
> 
> Does someone know if it is possible, at all, to have ATA devices
> showing up as non-legacy PCI devices in Qemu?  IDE interfaces are
> placed (and locked) in Legacy mode, meaning default IRQs and IO ports
> are used.  This means just our old ISA code will be used.  To support
> non-legacy modes, it would be nice if I could do some testing.  Does
> someone have suggestions?

Try:

--- qemu-0.9.0+20070816/hw/pc.c~        2007-06-06 18:26:13.000000000 +0200
+++ qemu-0.9.0+20070816/hw/pc.c 2008-01-28 18:25:00.000000000 +0100
@@ -676,6 +676,8 @@
     qemu_irq *cpu_irq;
     qemu_irq *i8259;

+    pci_enabled = 1;
+
     linux_boot = (kernel_filename != NULL);

     /* init CPUs */

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


