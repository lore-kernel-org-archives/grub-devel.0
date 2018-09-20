Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g2zJ5-0006Ji-Mu
	for mharc-grub-devel@gnu.org; Thu, 20 Sep 2018 09:47:47 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42646)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1g2zJ0-0006JY-Ii
	for grub-devel@gnu.org; Thu, 20 Sep 2018 09:47:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1g2zIx-0002ZT-SK
	for grub-devel@gnu.org; Thu, 20 Sep 2018 09:47:42 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:45381)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1g2zIx-0002SE-F7
	for grub-devel@gnu.org; Thu, 20 Sep 2018 09:47:39 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1870563AbeITNrd (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 20 Sep 2018 15:47:33 +0200
Date: Thu, 20 Sep 2018 15:47:33 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: dann frazier <dann.frazier@canonical.com>
Cc: grub-devel@gnu.org, Leif Lindholm <leif.lindholm@linaro.org>
Subject: Re: [RFC][PATCH 0/2] grub-install: Use arm-efi target EFI-mode QEMU
	virt machines
Message-ID: <20180920134733.GB17654@router-fw-old.i.net-space.pl>
References: <20180828193348.31676-1-dann.frazier@canonical.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180828193348.31676-1-dann.frazier@canonical.com>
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
X-List-Received-Date: Thu, 20 Sep 2018 13:47:47 -0000

On Tue, Aug 28, 2018 at 01:33:46PM -0600, dann frazier wrote:
> Now that Leif has fixed up the arm-uefi target, I'm looking at adding that
> support into Debian/Ubuntu for virtual machines. One issue is that
> 'grub-install' errors out by default when only the arm-efi flavor is
> installed:
>
> $ sudo grub-install
> grub-install: error: /usr/lib/grub/arm-uboot/modinfo.sh doesn't exist. Please specify --target or --directory
>
> This series avoids that by whitelisting EFI-based linux/virt platforms.

In general LGTM except one nit pick. I will describe it in separate email.

Anyway, I am not ARM expert, so, I will push the patches if Leif is OK with them.
Or at least dose not object.

Leif?

Daniel

