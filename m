Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M9TMo-0007Cg-6o
	for mharc-grub-devel@gnu.org; Wed, 27 May 2009 20:21:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M9TMm-0007CO-GE
	for grub-devel@gnu.org; Wed, 27 May 2009 20:21:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M9TMi-0007C0-Vx
	for grub-devel@gnu.org; Wed, 27 May 2009 20:21:04 -0400
Received: from [199.232.76.173] (port=51086 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M9TMi-0007Bv-PO
	for grub-devel@gnu.org; Wed, 27 May 2009 20:21:00 -0400
Received: from fed1rmmtao101.cox.net ([68.230.241.45]:60789)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <joey+lists@kidfixit.com>) id 1M9TMi-000800-6S
	for grub-devel@gnu.org; Wed, 27 May 2009 20:21:00 -0400
Received: from fed1rmimpo02.cox.net ([70.169.32.72]) by fed1rmmtao101.cox.net
	(InterMail vM.7.08.02.01 201-2186-121-102-20070209) with ESMTP id
	<20090528002058.NURU17670.fed1rmmtao101.cox.net@fed1rmimpo02.cox.net>
	for <grub-devel@gnu.org>; Wed, 27 May 2009 20:20:58 -0400
Received: from mail.phx1.kidfixit.com ([70.176.72.70])
	by fed1rmimpo02.cox.net with bizsmtp
	id woLx1b00A1Wz6ty04oLxvc; Wed, 27 May 2009 20:20:58 -0400
X-Authority-Analysis: v=1.0 c=1 a=lr75EiYG7KsA:10 a=K_ZfvlqoycoA:10
	a=oGMlB6cnAAAA:8 a=oR5vteYACYkzEigSedwA:9 a=-Qd9GZE6p447hYd2wzgA:7
	a=0mmj20NRgDrbm21bWTrIvr6jFzMA:4
X-CM-Score: 0.00
Received: from toolshiner.phx1.kidfixit.com (unknown [10.1.0.2])
	(using TLSv1 with cipher ADH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.phx1.kidfixit.com (Postfix) with ESMTP id 7BDC7806BA83
	for <grub-devel@gnu.org>; Thu, 28 May 2009 00:20:57 +0000 (UTC)
References: <4A134342.6000808@gmail.com>
Message-ID: <cone.1243470057.207017.26809.1000@toolshiner.phx1.kidfixit.com>
X-Mailer: http://www.courier-mta.org/cone/
From: Joey Korkames <joey+lists@kidfixit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 27 May 2009 17:20:57 -0700
Mime-Version: 1.0
Content-Type: text/plain; format=flowed; charset="US-ASCII"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: pxegrub not loading on broadcom undi pxe-2.1 v9.4.5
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
X-List-Received-Date: Thu, 28 May 2009 00:21:04 -0000

Joe McDonagh writes:

> Hi all, I am having a rough time getting pxegrub to boot on a silicon 
> mechanics whitebox. I compiled the source from grub-1.96, and tried the 
> svn version, both with the same results. I haven't yet tested any other 
> systems, however this is what I see from tcpdump on the server (there is 
> only one client on this specific network):
> 
8% snip %8
> 
> 
> The PXE client at this point is just sitting there doing nothing. Does 
> this look familiar to anyone? Not sure if the bad checksums have 
> anything to do with it. It might be worth nothing that the PXE server is 
> a virtual machine bridged to a NIC on the host.

Broadcom & NVIDIA PXE Roms are the worst in my experience - slow and buggy.
I've had to upgrade ROMs on motherboards with these before.

I'd start by making sure you're using the latest tftpd-hpa server. Then test booting 
the latest pxelinux.0 from syslinux.zytor.com.
If that works, then your grub2 build process might need a look-see.

MODULES="pxe pxecmd help reboot serial multiboot pc configfile
normal linux bsd chain echo ls sleep elf aout terminfo handler boot efiemu
efiemu_pnvram acpi mmap xnu vbe vbetest vbeinfo font gfxterm biosdisk ufs"

grub-mkimage --output=core.img --prefix="(pxe)/defaulttftprootdir/grub2" $MODULES
cat /usr/lib/grub/i386-pc/pxeboot.img core.img > pxegrub2




