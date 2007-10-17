Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ii4g1-00051W-U5
	for mharc-grub-devel@gnu.org; Wed, 17 Oct 2007 04:54:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ii4g1-00050w-1e
	for grub-devel@gnu.org; Wed, 17 Oct 2007 04:54:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ii4g0-00050c-GJ
	for grub-devel@gnu.org; Wed, 17 Oct 2007 04:54:52 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ii4g0-00050U-6d
	for grub-devel@gnu.org; Wed, 17 Oct 2007 04:54:52 -0400
Received: from smtp-vbr14.xs4all.nl ([194.109.24.34])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1Ii4fz-0002vI-Hx
	for grub-devel@gnu.org; Wed, 17 Oct 2007 04:54:51 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr14.xs4all.nl (8.13.8/8.13.8) with ESMTP id l9H8sonZ015616
	for <grub-devel@gnu.org>; Wed, 17 Oct 2007 10:54:50 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20071017084431.GA17289@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Wed, 17 Oct 2007 10:55:56 +0200
In-Reply-To: <20071017084431.GA17289@thorin> (Robert Millan's message of "Wed, 
	17 Oct 2007 10:44:31 +0200")
Message-ID: <87fy0aqfvn.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] split i386-generic part of i386/pc/loader.h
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
X-List-Received-Date: Wed, 17 Oct 2007 08:54:53 -0000

Robert Millan <rmh@aybabtu.com> writes:

Hi,

[...]

> 2007-10-17  Robert Millan  <rmh@aybabtu.com>
>
> 	* include/grub/i386/loader.h: New file.
>
> 	* include/grub/i386/pc/loader.h (grub_linux_prot_size): Moved to ...
> 	* include/grub/i386/loader.h (grub_linux_prot_size): ... here.
> 	* include/grub/i386/pc/loader.h (grub_linux_tmp_addr): Moved to ...
> 	* include/grub/i386/loader.h (grub_linux_tmp_addr): ... here.
> 	* include/grub/i386/pc/loader.h (grub_linux_real_addr): Moved to ...
> 	* include/grub/i386/loader.h (grub_linux_real_addr): ... here.
> 	* include/grub/i386/pc/loader.h (grub_os_area_addr): Moved to ...
> 	* include/grub/i386/loader.h (grub_os_area_addr): ... here.
> 	* include/grub/i386/pc/loader.h (grub_os_area_size): Moved to ...
> 	* include/grub/i386/loader.h (grub_os_area_size): ... here.
> 	* include/grub/i386/pc/loader.h (grub_linux_boot_zimage): Moved to ...
> 	* include/grub/i386/loader.h (grub_linux_boot_zimage): ... here.
> 	* include/grub/i386/pc/loader.h (grub_linux_boot_bzimage): Moved to ...
> 	* include/grub/i386/loader.h (grub_linux_boot_bzimage): ... here.
> 	* include/grub/i386/pc/loader.h (grub_multiboot_real_boot): Moved to ...
> 	* include/grub/i386/loader.h (grub_multiboot_real_boot): ... here.
> 	* include/grub/i386/pc/loader.h (grub_multiboot2_real_boot): Moved to ...
> 	* include/grub/i386/loader.h (grub_multiboot2_real_boot): ... here.
> 	* include/grub/i386/pc/loader.h (grub_rescue_cmd_linux): Moved to ...
> 	* include/grub/i386/loader.h (grub_rescue_cmd_linux): ... here.
> 	* include/grub/i386/pc/loader.h (grub_rescue_cmd_initrd): Moved to ...
> 	* include/grub/i386/loader.h (grub_rescue_cmd_initrd): ... here.

Same as the last patch:

(...): Move from here...
(...): ... to here.

btw, it is easier to do:

 	* include/grub/i386/pc/loader.h (grub_linux_prot_size)
 	(grub_linux_tmp_addr, grub_linux_real_addr): Moved from here...
 	* include/grub/i386/loader.h  (grub_linux_prot_size)
 	(grub_linux_tmp_addr, grub_linux_real_addr): ...to here.

Please have a close look how things like this were done in older
patches, to get a feeling on how to write this down.

--
Marco




