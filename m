Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BbI91-0001w2-RU
	for mharc-grub-devel@gnu.org; Fri, 18 Jun 2004 08:06:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BbI90-0001vl-Ha
	for grub-devel@gnu.org; Fri, 18 Jun 2004 08:06:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BbI8z-0001vV-SW
	for grub-devel@gnu.org; Fri, 18 Jun 2004 08:06:54 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BbI8z-0001vI-P7
	for grub-devel@gnu.org; Fri, 18 Jun 2004 08:06:53 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BbI6R-0001sX-SZ
	for grub-devel@gnu.org; Fri, 18 Jun 2004 08:04:16 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id B4AC8426D; Fri, 18 Jun 2004 14:04:11 +0200 (CEST)
Date: Fri, 18 Jun 2004 14:04:11 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040618120411.GA20750@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040615113103.GA4639@artax.karlin.mff.cuni.cz>
	<87pt7zag0e.fsf@marco.marco-g.com>
	<20040616115034.GA20649@artax.karlin.mff.cuni.cz>
	<200406181245.25715.okuji@enbug.org>
	<87brjh5e9u.fsf@marco.marco-g.com>
	<20040618113824.GA17328@artax.karlin.mff.cuni.cz>
	<87659p5bw2.fsf@marco.marco-g.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87659p5bw2.fsf@marco.marco-g.com>
User-Agent: Mutt/1.5.6i
From: ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr)
Subject: Re: Autoloading WAS: normal/cmdline bug & patch
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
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
X-List-Received-Date: Fri, 18 Jun 2004 12:06:54 -0000

> >
> > linux.mod cmd linux
> > ext2.mod fs /"file" like magic-recognition pattern (may have whitespaces)/
> 
> How do you know which filesystem to use?  For example when accessing a
> ufs filesystem?

Do you tried unix command 'file' on some partition?
e.g.:

$ file -sk /dev/hda1
/dev/hda1: x86 boot sector, code offset 0x58, OEM-ID "MSWIN4.1",
sectors/cluster 8, Media descriptor 0xf8, heads 240, hidden sectors
1164303, sectors 10251297 (volumes > 32 MB) , FAT (32 bit), sectors/FAT
9993, rootdir cluster 655, reserved3 0x800000, serial number 0x164d1002,
label: "WIN        "
$ file -sk /dev/hda2
/dev/hda2: x86 boot sector, code offset 0x48\012- Linux rev 0.0 ext2
filesystem data (mounted or unclean)

I think every fs can be identified using some "magic". This was what i
mean by "file" like recognition pattern.

> How about loading all filesystems explicitly in grub.conf?

yes this is much simper (and with less bugs be here), but user must know
which fs he uses. But he can have comfort when booting grub from CD, not
to load every fs module by grub.conf and also not to type insmod.
(Ok, in grub.conf will be specified something like fs-auto.mod which
will implement domain 'fs' for module autoloader.)

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.46332982316



