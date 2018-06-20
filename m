Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fVaYc-0005ow-Cq
	for mharc-grub-devel@gnu.org; Wed, 20 Jun 2018 06:41:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41499)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fVaYZ-0005mO-HY
	for grub-devel@gnu.org; Wed, 20 Jun 2018 06:41:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fVaYV-000157-L3
	for grub-devel@gnu.org; Wed, 20 Jun 2018 06:41:43 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:33561)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fVaYV-00014H-9T
	for grub-devel@gnu.org; Wed, 20 Jun 2018 06:41:39 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1845458AbeFTKlf (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 20 Jun 2018 12:41:35 +0200
Date: Wed, 20 Jun 2018 12:41:35 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: jame88fane@gmx.de
Cc: 'Daniel Kiper' <dkiper@net-space.pl>, grub-devel@gnu.org
Subject: Re: Grub2 EFI: compatibility with wimboot
Message-ID: <20180620104135.GC4455@router-fw-old.local.net-space.pl>
References: <001001d3fcfa$a3abb880$eb032980$@gmx.de>
	<20180615120737.GA17811@router-fw-old.local.net-space.pl>
	<005101d404cc$5284c760$f78e5620$@gmx.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <005101d404cc$5284c760$f78e5620$@gmx.de>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 20 Jun 2018 10:41:44 -0000

On Fri, Jun 15, 2018 at 07:14:29PM +0200, jame88fane@gmx.de wrote:
> Okay,
> wimboot works in Grub2 Legacy for example:
>
> # Successfully boots
> menuentry "Windows 7" {
> 	set ISOpath="/img/windows_7.iso"
> 	loopback loop $ ISOpath
> 	linux16 /boot/wimboot/wimboot
> 	initrd16 \
> 		newc:bootmgr:(loop)/bootmgr \
> 		newc:bcd:(loop)/boot/bcd \
> 		newc:boot.sdi:(loop)/boot/boot.sdi \
> 		newc:boot.wim:(loop)/sources/boot.wim
> }
>
> Because I can not use linux16 in Grub2 EFI, I use only linux but this
> creates a blackscreen (with the chaining it does not work either).
>
> I also asked the developers of wimboot they said grub2 could not load EFI
> binarys directly.
> So I ask, is that the case?
>
> P.S.
> I found this maybe this helps:
> https://superuser.com/questions/1093986/boot-with-wimboot-a-windows-x64-imag
> e-on-uefi-32-bits

Wait, are you trying to run Windows UEFI x64 on UEFI x32 (to be precise
ia32) platform? It seems to me that such configs are not supported.
Additionally, paths above show that you are trying to use legacy
BIOS stuff. It will not run on UEFI platforms. I think that you
should use more or less something like that (+/- /amd64 part):
  - /amd64/boot/boot.sdi,
  - /amd64/efi/microsoft/boot/bcd,
  - /amd64/efi/boot/bootx64.efi
  - /amd64/winpe.wim.

So, more or less there is a chance that the issue is not related to GRUB2.

Daniel

