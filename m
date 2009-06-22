Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MIqV6-0001Hb-Tg
	for mharc-grub-devel@gnu.org; Mon, 22 Jun 2009 16:52:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MIqV4-0001GF-Gr
	for grub-devel@gnu.org; Mon, 22 Jun 2009 16:52:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MIqV0-0001CK-Bn
	for grub-devel@gnu.org; Mon, 22 Jun 2009 16:52:22 -0400
Received: from [199.232.76.173] (port=57197 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MIqUz-0001Bn-Qx
	for grub-devel@gnu.org; Mon, 22 Jun 2009 16:52:17 -0400
Received: from aybabtu.com ([69.60.117.155]:33938)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MIqUz-0000ph-Am
	for grub-devel@gnu.org; Mon, 22 Jun 2009 16:52:17 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MIpRx-0008OU-Kf
	for grub-devel@gnu.org; Mon, 22 Jun 2009 21:45:06 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MIqUv-0002Xz-KI
	for grub-devel@gnu.org; Mon, 22 Jun 2009 22:52:13 +0200
Date: Mon, 22 Jun 2009 22:52:13 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090622205213.GB7871@thorin>
References: <20090621181748.GA21152@thorin> <20090621225332.GB2360@thorin>
	<1245633761.9864.34.camel@mj> <20090622095252.GC8969@thorin>
	<1245699543.2561.1.camel@mj>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1245699543.2561.1.camel@mj>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [PATCH] access gdtdesc on segment 0 unconditionally (Re:
	[PATCH] i386-qemu port)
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
X-List-Received-Date: Mon, 22 Jun 2009 20:52:22 -0000

On Mon, Jun 22, 2009 at 03:39:03PM -0400, Pavel Roskin wrote:
> On Mon, 2009-06-22 at 11:52 +0200, Robert Millan wrote: 
> > > Since %cs is pointing to the code, it should be possible to point it to
> > > gdtdesc.  They should be nearby.
> > 
> > It is nearby, but the address reference for `gdtdesc' is absolute, NOT
> > relative to %cs.  Of course, when %cs is 0 that's no problem.  But in my
> > case I can't set %cs to 0 because my code is above 0x10000.
> 
> I think we can remove ADDR32 from the command.  I tried that on i386-pc
> and it works in qemu and on real hardware.  I don't see any need to use
> a 32-bit address in the lgdt command.

This won't build.  I don't think it's possible to use relative addresses
with this particular instruction.  "DATA32 lgdt %cs:gdtdesc" results in:

  boot_img-boot_i386_qemu_boot.o: In function `real_to_prot':
  (.text+0x64): relocation truncated to fit: R_386_16 against `.text'

What's the problem with removing %cs?  It's presence there is bogus.  It
*seems* to indicate gdtdesc is a segment-relative reference, but in fact
it's not, and it just happens to work because %cs was set to 0.

Note: "ADDR32 lgdt %cs:gdtdesc" builds, but generates an absolute address
too.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


