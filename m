Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fW0kC-0001BK-Ro
	for mharc-grub-devel@gnu.org; Thu, 21 Jun 2018 10:39:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34629)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fW0k9-0001At-UD
	for grub-devel@gnu.org; Thu, 21 Jun 2018 10:39:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fW0k6-0004sP-PJ
	for grub-devel@gnu.org; Thu, 21 Jun 2018 10:39:25 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:35461)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fW0k6-0004rp-EB
	for grub-devel@gnu.org; Thu, 21 Jun 2018 10:39:22 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1845609AbeFUOjR (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 21 Jun 2018 16:39:17 +0200
Date: Thu, 21 Jun 2018 16:39:17 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: jame88fane@gmx.de
Cc: 'Daniel Kiper' <dkiper@net-space.pl>, grub-devel@gnu.org
Subject: Re: Grub2 EFI: compatibility with wimboot
Message-ID: <20180621143917.GD4455@router-fw-old.local.net-space.pl>
References: <001001d3fcfa$a3abb880$eb032980$@gmx.de>
	<20180615120737.GA17811@router-fw-old.local.net-space.pl>
	<005101d404cc$5284c760$f78e5620$@gmx.de>
	<20180620104135.GC4455@router-fw-old.local.net-space.pl>
	<000101d408ab$3052f580$90f8e080$@gmx.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <000101d408ab$3052f580$90f8e080$@gmx.de>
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
X-List-Received-Date: Thu, 21 Jun 2018 14:39:27 -0000

On Wed, Jun 20, 2018 at 05:27:23PM +0200, jame88fane@gmx.de wrote:
> No it is windows UEFI 64bit on a UEFI 64bit platform

Great!

> it doesn't matter anyway because even if I try to boot only Wimboot EFI from
> Grub2 EFI without parameters I also get a blackscreen.
>
> I mean:
>
> menuentry "Windows 7" {
> linux /boot/wimboot/wimboot
>  }
>
> I can't get linux16 to work in EFI, can I?

As I can see this command is enabled on UEFI x64 platforms. However,
there is a pretty good chance that it does not work and probably it
should be disabled in the future on UEFI compatible platforms. Anyway,
I have managed to boot Windows using wimboot with chainloader. It
required some experiments and wimboot code reading.

First of all you have to have an EFI System Partition (ESP) on a disk
(probably other FAT formated partitions will work too; however, I have
not tested that). Then you have to copy wimboot, bcd, boot.sdi and
boot.wim to the ESP root directory. Please use UEFI x64 binaries. After
that boot GRUB and execute following commands from its command line:

  set root=(hd0,1) # This have to be an ESP.
  chainloader /wimboot rawbcd rawwim
  boot

By the way, wimboot command line processing is very crude. It is sad
that it does not accept paths to required files. I hope that it will
be fixed at some point.

There is also another option. Copy follwing files to an ESP:
  - /amd64/efi/boot/bootx64.efi -> ESP:/efi/microsoft/boot/bootx64.efi
    (do not use /amd64/bootmgr.efi; it is designated for ISO images;
    it will not work; additionally, destination does no matter in this
    case; directory and file name can be arbitrary one),
  - /amd64/boot/boot.sdi -> ESP:/boot/boot.sdi
  - /amd64/efi/microsoft/boot/bcd -> ESP:/efi/microsoft/boot/bcd
  - /amd64/winpe.wim -> ESP:/sources/boot.wim

After that boot GRUB and execute follwing commands from its
command line:

  set root=(hd0,1) # This have to be an ESP.
  chainloader /efi/microsoft/boot/bootx64.efi
  boot

You are done! Have a fun!

WRT GRUB linux command. I think that there is a bug or lack of support
in GRUB and/or wimboot for something. Probably this is small thing.
Sadly I do not have time to investigate it further. If somebody would
like to take a look at the issue and prepare the patches then I am happy
to review them.

FYI, I have tested that with GRUB upstream.

By the way, I think that it is worth putting this doc at iPXE webpage
and/or GRUB doc. Any volunteers?

Daniel

