Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YhvCY-0002tC-VD
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2015 03:24:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55753)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dietmar@proxmox.com>) id 1YhvCX-0002sj-1O
	for grub-devel@gnu.org; Tue, 14 Apr 2015 03:24:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dietmar@proxmox.com>) id 1YhvCS-0002Ny-R6
	for grub-devel@gnu.org; Tue, 14 Apr 2015 03:24:04 -0400
Received: from proxmox.maurer-it.com ([94.136.31.133]:38449)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dietmar@proxmox.com>) id 1YhvCS-0002LL-KM
	for grub-devel@gnu.org; Tue, 14 Apr 2015 03:24:00 -0400
Received: from proxmox.maurer-it.com (localhost.localdomain [127.0.0.1])
	by proxmox.maurer-it.com (Proxmox) with ESMTP id 8480CAD08F7;
	Tue, 14 Apr 2015 09:23:29 +0200 (CEST)
Date: Tue, 14 Apr 2015 09:23:26 +0200 (CEST)
From: Dietmar Maurer <dietmar@proxmox.com>
To: Thomas Schmitt <scdbackup@gmx.net>, grub-devel@gnu.org
Message-ID: <1020823566.14.1428996206628.JavaMail.open-xchange@ronja.mits.lan>
In-Reply-To: <19949562642841787556@scdbackup.webframe.org>
References: <20150413204906.4a4897b0@opensuse.site>
	<19949562642841787556@scdbackup.webframe.org>
Subject: Re: grub-mkrescue problems in argp_parse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Medium
X-Mailer: Open-Xchange Mailer v7.6.2-Rev12
X-Originating-Client: com.openexchange.ox.gui.dhtml
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 94.136.31.133
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 14 Apr 2015 07:24:06 -0000

> Dietmar Maurer wrote:
> > > After reverting the following commit everything works again:
> > > http://git.savannah.gnu.org/cgit/grub.git/commit/?id=cf47a2fba5852014bc59959c5e357e8313933414
> 
> Andrei Borzenkov wrote:
> > It chokes on -V which is "display version and exit" in argp.
> 
> Alternative -as mkisofs option:  -volid 'PVE'
> 
> With old grub-mkrescue(.in) of 1.99, the version option was -v,
> which would collide with the -as mkisofs option which has as alias
> the word "-verbose".

OK, that works - thanks!

> > I still
> > believe this patch was mistake; it leaves no possibility to
> > disambiguate between grub and external options.
> 
> So we are back at the reasons why i proposed to introduce
> a new tool  grub-mkiso.c  with clear distinction of arguments
> for grub-mkiso and xorriso, and to have an artlessly implemented
> but high-fidelity compatibility mode for emulating old
> grub-mkrescue(.in).

It is quite easy to detect if there is a '--' in the argument list.
So you could disable magic code if you find '--'?

> My proposal of such an artless shell-to-C translation is posted as
> 
>   http://lists.gnu.org/archive/html/grub-devel/2014-10/msg00000.html
> 
> (Dietmar's command line would be for new grub-mkiso then.)
> 
> 
> ----------------------------------------------------------------
> Some xorriso musings:
> 
> Dietmar Maurer wrote:
> > > # grub-mkrescue -o pve-cd.iso data-gz -- -z -r -V 'PVE' -c boot/boot.cat
> > > -isohybrid-gpt-basdat -partition_offset 16 -c boot/boot.ca
> 
> This seems to be mangled a bit. Especially the double
> option -c. Were there more options ?

This was just a mistake.

> -isohybrid-gpt-basdat might collide with xorriso options
> used by grub-mkrescue. (It is intended for ISOLINUX/GRUB2
> BIOS/EFI hybrids. E.g. debian-7.7.0-amd64-netinst.iso.)
> 
> -partition_offset 16 is not really compliant with UEFI specs,
> which prescribe a single MBR partition starting at block 1,
> if GPT is present.
> The whole ISOLINUX/GRUB2 isohybrid world does not care about
> that prescription. But grub-mkrescue does.

OK, I will try without those options.
 
> To save some intermediate disk space:
> The generic xorriso command
>   -set_filter_r --zisofs ...paths.in.iso... --
> can do the mkzftree(1) compression on the fly, if libz is
> linked in.

Many thanks for your help.

- Dietmar


