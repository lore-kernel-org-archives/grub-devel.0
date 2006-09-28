Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GSvh9-0000ef-JR
	for mharc-grub-devel@gnu.org; Thu, 28 Sep 2006 09:12:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GSvh7-0000e2-Sx
	for grub-devel@gnu.org; Thu, 28 Sep 2006 09:12:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GSvh6-0000dR-BC
	for grub-devel@gnu.org; Thu, 28 Sep 2006 09:12:53 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GSvh6-0000dO-9B
	for grub-devel@gnu.org; Thu, 28 Sep 2006 09:12:52 -0400
Received: from [212.27.42.35] (helo=smtp5-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GSvmB-0002bg-OP
	for grub-devel@gnu.org; Thu, 28 Sep 2006 09:18:07 -0400
Received: from imp1-g19.free.fr (imp1-g19.free.fr [212.27.42.1])
	by smtp5-g19.free.fr (Postfix) with ESMTP id 656BD27631;
	Thu, 28 Sep 2006 15:12:51 +0200 (CEST)
Received: by imp1-g19.free.fr (Postfix, from userid 33)
	id 5D8214627; Thu, 28 Sep 2006 15:12:51 +0200 (CEST)
Received: from 129.184.84.11 ([129.184.84.11]) 
	by imp1-g19.free.fr (IMP) with HTTP 
	for <tgingold@127.0.0.1>; Thu, 28 Sep 2006 15:12:51 +0200
Message-ID: <1159449171.451bca534a8a7@imp1-g19.free.fr>
Date: Thu, 28 Sep 2006 15:12:51 +0200
From: tgingold@free.fr
To: "bibo,mao" <bibo.mao@intel.com>
References: <1159443706.451bb4fad4e1a@imp6-g19.free.fr>
	<451BC8E9.7080905@intel.com>
In-Reply-To: <451BC8E9.7080905@intel.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
User-Agent: Internet Messaging Program (IMP) 3.2.5
X-Originating-IP: 129.184.84.11
Content-Transfer-Encoding: quoted-printable
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: Grub for ia64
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
X-List-Received-Date: Thu, 28 Sep 2006 13:12:54 -0000

Quoting "bibo,mao" <bibo.mao@intel.com>:

> It is great!!!, I will test on my IA64 box tommorrow. And I have few mi=
nor
> comments like this.
>    whether kern/ia64/efi/init.c can be common for all architectures of =
efi
> platform, only grub_arch_sync_caches is different, this function can be
> placed
> on arch specific place. Function find_mmap_size can fit for all
> architectures.
Correct.

>     why write different grub_efi_allocate_pages/grub_efi_free_boot_page=
s, we
> can
> modify these two functions to fit for all architecture EFI platform.
They are slightly different.
Pages allocated by grub_efi_allocate_boot_pages won't be freed at grub
exit.  This is very important to load linux/initrd/modules on pages which=
 won't
be touched!
These functions could be moved to kern/efi/mm.c.

Tristan.


