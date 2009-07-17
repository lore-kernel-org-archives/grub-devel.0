Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MRvx5-00049C-6o
	for mharc-grub-devel@gnu.org; Fri, 17 Jul 2009 18:30:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MRvx3-000496-Cg
	for grub-devel@gnu.org; Fri, 17 Jul 2009 18:30:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MRvww-00041u-Qf
	for grub-devel@gnu.org; Fri, 17 Jul 2009 18:30:48 -0400
Received: from [199.232.76.173] (port=37414 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MRvww-00041r-MS
	for grub-devel@gnu.org; Fri, 17 Jul 2009 18:30:42 -0400
Received: from mail-ew0-f217.google.com ([209.85.219.217]:48491)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MRvww-0005re-7E
	for grub-devel@gnu.org; Fri, 17 Jul 2009 18:30:42 -0400
Received: by ewy17 with SMTP id 17so1162151ewy.42
	for <grub-devel@gnu.org>; Fri, 17 Jul 2009 15:30:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=R6LxQh7oqp34LQdnZRYPPArSpEcLCk8it1tQlqCkLjk=;
	b=LfPfbZC3AUn2cW6XT1bA+ydIeQ/AdqvAjILxCk1nZ6phaZb4fXsLjmf4NKFgVrMq/4
	E0rNrHwgxcfgwWnaZzoaoFUaZQH3MY9FU6IfTQYrL7hQPXgmov6u5VXmoznQ92i9hHeN
	Qag/ty4YrYM6RiTb7gcFr22+hVX1D19rQwuH0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=ZAaP6Ew1M+4S4nxKC8HNsht2jSOcPeeKLgheSUYygRGW8+S5USJYLJiPokzdvaeUIQ
	NmoUzTg9fymsadDTy0wwcOeTzroXTMHx1f557wablg2izm0DxqV+VnaFq13s9bdpa6Ew
	P6/QpRS4Y2j1XO8PDZEcd5ukvLaTQ7GxNM4gA=
MIME-Version: 1.0
Received: by 10.210.131.6 with SMTP id e6mr1949592ebd.63.1247869840058; Fri, 
	17 Jul 2009 15:30:40 -0700 (PDT)
Date: Sat, 18 Jul 2009 00:30:39 +0200
Message-ID: <d7ead6de0907171530k374bb8a3p8f1fb0e0db8b4240@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: haiku-development@freelists.org, 
	The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: Re: [PATCH 1/1] Add Multiboot Support to the Stage2 loader.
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
X-List-Received-Date: Fri, 17 Jul 2009 22:30:49 -0000

>I was having trouble booting Haiku from a partition on my Acer Aspire
>One, so I added multiboot support to zbeos.
>It uses the a.out kludge to load at 0x100000 (1mb) and then relocates
>itself down to 0x10000, its expected location.
Nice
>Loading boot_loader_bios_ia32 as ELF also works, but grub refuses to
>load it below 1MB, despite what the multiboot header says (ELF header
>has priority).
aout_kludge has priority. Just some forks of grub (e.g. the one
supplied with Solaris) are buggy. USe grub2 or at very least grub-0.97

>There is one downside to loading zbeos directly with GRUB: It won't
>find its boot volume, so the menu needs to be used to select it -
>I worked around this with a small shell script (meant to be run from a
>trunk checkout post build, passed the BIOS Drive ID in hex (80, 81,
>etc.) and the partition offset in sectors (the one makebootable
>outputs)) that manually patches zbeos.
>The reason it needs to be run from a checkout/built copy is that it
>runs objdump on the built bootloader to find the address to write
>gBootDriveID and gBootPartitionOffset.

>I tried adding a partition ID field, based on the multiboot info struct, but-
> 1) GRUB passes the ID/Drive of the partition the multiboot image was
>loaded from, so this would only be feasible with a GRUB bfs driver.
No. It corresponds to current root drive. Kernel can be loaded from
another partition. E.g
root=hd0,1
multiboot (hd0,2)/kernel
Then hd0,1 will be passed as root
Additionally in my personal git you'll find a working BFS driver
> 2) The bootloader's partition IDs are not equivalent to grub partition numbers.
Is it difficult to transform? Normally it shouldn't be.
Actually passing root drive as a parameter may be more useful

>Note that GRUB2 will not load a.out kludge multiboot files, only GRUB
>Legacy will. This appears to be a defect or limitation.
At least latest version of grub loads aout-kludges

>This would all be more useful if:
>GRUB could read bfs partitions and makebootable touched zbeos so this
>script didn't need to exist.
>Currently, zbeos needs to be copied to a grub-bootable partition, obviously.
using mbi is much cleaner. patching loaded paylod is just a dirty fix

>To be honest, I think this is a development into the wrong direction. I don't
>see any advantage in supporting multiboot. If you have trouble booting Haiku
>with the current boot method, it would be much better to fix the problems
>rather than adding another method.
multiboot can be useful in many situations. E.g. coreboot, VMs,
booting from images or drives invisible from BIOS or
alternative bootloaders for special cases (e.g. 'x' which loads from dos).
Correct me if I'm wrong but unfortunately with this patch some of
these benefits are inaccessible because stage2 bootloader still uses
BIOS to find kernels. This can be solved by one of 2 ways:
1) making kernel support multiboot. If mbi doesn't contain enough info
say which fields do you need and probably they can be added to either
multiboot or currently WIP multiboot2. This step doesn't mean to
abandon current stage2 booter. stage2 booter can comply with
multiboot(2) which would allow it to load other kernels as well.
Additionally multiboot2 is meant to be portable. I think users
multibooting e.g. solaris and haiku would be happy to use haiku booter
to load both. Another possibility is to make kernel accept both
protocols like e.g. NetBSD does but this is probably harder to
maintain.
2) passing all required files to stage2 booter as modules

> If anyone would like, I'd be glad to add cmdline support!
Command line is very important. It allows users to pass secondary
booters seaminglessly and not waiting 5 seconds at every menu



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


