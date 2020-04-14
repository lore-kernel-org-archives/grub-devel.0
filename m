Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jORzG-000509-0e
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2020 16:16:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46024)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jORzD-0004y5-MP
 for grub-devel@gnu.org; Tue, 14 Apr 2020 16:16:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jORzA-0001wO-MK
 for grub-devel@gnu.org; Tue, 14 Apr 2020 16:16:46 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:39790)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jORzA-0001u4-4U
 for grub-devel@gnu.org; Tue, 14 Apr 2020 16:16:44 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55718 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S83350AbgDNUQi (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 14 Apr 2020 22:16:38 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 14 Apr 2020 22:16:30 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Steve Langasek <steve.langasek@ubuntu.com>,
 Dimitri John Ledkov <xnox@ubuntu.com>, Hans de Goede <hdegoede@redhat.com>
Subject: Re: [PATCH v2] templates: Output a menu entry for firmware setup on
 UEFI FastBoot systems
Message-ID: <20200414201630.d6gr2lhhl64jny73@tomti.i.net-space.pl>
References: <20200407142139.316705-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200407142139.316705-1-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 14 Apr 2020 20:16:49 -0000

On Tue, Apr 07, 2020 at 04:21:39PM +0200, Javier Martinez Canillas wrote:
> From: Steve Langasek <steve.langasek@ubuntu.com>
>
> The fwsetup command allows to reboot into the EFI firmware setup menu, add
> a template to include a menu entry on EFI systems that makes use of that
> command to reboot into the EFI firmware settings.
>
> This is useful for users since the hotkey to enter into the EFI setup menu
> may not be the same on all systems so users can use the menu entry without
> needing to figure out what key needs to be pressed.
>
> Also, if fastboot is enabled in the BIOS then often it is not possible to
> enter the firmware setup menu. So the entry is again useful for this case.
>
> Signed-off-by: Steve Langasek <steve.langasek@ubuntu.com>
> Signed-off-by: Dimitri John Ledkov <xnox@ubuntu.com>
> Signed-off-by: Hans de Goede <hdegoede@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>

Except nit below Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

> ---
>
> Changes in v2:
> - Improve commit message.
> - Squash latest changes from the Ubuntu branch.
> - Address issues pointed out by Daniel Kiper in v1.
> Patch-cc: Daniel Kiper <daniel.kiper@oracle.com>
>
>  Makefile.util.def               |  6 +++++
>  util/grub.d/30_uefi-firmware.in | 44 +++++++++++++++++++++++++++++++++
>  2 files changed, 50 insertions(+)
>  create mode 100644 util/grub.d/30_uefi-firmware.in
>
> diff --git a/Makefile.util.def b/Makefile.util.def
> index 1e0799a68f9..d9e2bd84de8 100644
> --- a/Makefile.util.def
> +++ b/Makefile.util.def
> @@ -515,6 +515,12 @@ script = {
>    installdir = grubconf;
>  };
>
> +script = {
> +  name = '30_uefi-firmware';
> +  common = util/grub.d/30_uefi-firmware.in;
> +  installdir = grubconf;
> +};
> +
>  script = {
>    name = '40_custom';
>    common = util/grub.d/40_custom.in;
> diff --git a/util/grub.d/30_uefi-firmware.in b/util/grub.d/30_uefi-firmware.in
> new file mode 100644
> index 00000000000..8bdbceef4ee
> --- /dev/null
> +++ b/util/grub.d/30_uefi-firmware.in
> @@ -0,0 +1,44 @@
> +#! /bin/sh
> +set -e
> +
> +# grub-mkconfig helper script.
> +# Copyright (C) 2012  Free Software Foundation, Inc.

s/2012/2020/

Daniel

