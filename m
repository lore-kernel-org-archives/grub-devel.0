Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gHpfF-000354-Pb
	for mharc-grub-devel@gnu.org; Wed, 31 Oct 2018 08:32:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51909)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gHpfD-000338-I0
	for grub-devel@gnu.org; Wed, 31 Oct 2018 08:32:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gHpf8-0002fp-QO
	for grub-devel@gnu.org; Wed, 31 Oct 2018 08:31:59 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:33831)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gHpf8-0002eF-CS
	for grub-devel@gnu.org; Wed, 31 Oct 2018 08:31:54 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1877753AbeJaMbu (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 31 Oct 2018 13:31:50 +0100
Date: Wed, 31 Oct 2018 13:31:50 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: grub-devel@gnu.org, pkg-grub-devel@alioth-lists.debian.net
Subject: Re: [PATCH] unix/platform: Initialize variable to fix grub-install on
	UEFI system
Message-ID: <20181031123150.GB13223@router-fw-old.i.net-space.pl>
References: <a3884beb-96a3-357b-abcb-44337148ef27@molgen.mpg.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a3884beb-96a3-357b-abcb-44337148ef27@molgen.mpg.de>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Wed, 31 Oct 2018 12:32:00 -0000

On Tue, Oct 23, 2018 at 03:00:13PM +0200, Paul Menzel wrote:
> Date: Tue, 23 Oct 2018 14:37:57 +0200
>
> On a UEFI system, were no boot entry *grub* is present, currently,
> `grub-install` fails with an error.
>
>     $ efibootmgr
>     BootCurrent: 0000
>     Timeout: 0 seconds
>     BootOrder: 0001,0006,0003,0004,0005
>     Boot0001  Diskette Drive
>     Boot0003* USB Storage Device
>     Boot0004* CD/DVD/CD-RW Drive
>     Boot0005  Onboard NIC
>     Boot0006* WDC WD2500AAKX-75U6AA0
>     $ sudo grub-install /dev/sda
>     Installing for x86_64-efi platform.
>     grub-install: error: efibootmgr failed to register the boot entry: Unknown error 22020.
>
> The error code is always different, and the error message (incorrectly)
> points to efibootmgr.
>
> But, the error is in GRUB???s function
> `grub_install_remove_efi_entries_by_distributor()`, where the variable
> `rc` for the return value, is uninitialized and never set, when no boot
> entry for the distributor is found.
>
> The content of that uninitialized variable is then returned as the error
> code of efibootmgr.
>
> Set the variable to 0, so that success is returned, when no entry needs
> to be deleted.
>
> Tested on Dell OptiPlex 7010 with firmware A28.
>
>     $ sudo ./grub-install /dev/sda
>     Installing for x86_64-efi platform.
>     Installation finished. No error reported.
>
> [1]: https://github.com/rhboot/efibootmgr/issues/100
>
> Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

