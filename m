Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hlauK-00082k-7L
	for mharc-grub-devel@gnu.org; Thu, 11 Jul 2019 11:22:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50198)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <dkiper@net-space.pl>) id 1hlauH-00080x-LX
 for grub-devel@gnu.org; Thu, 11 Jul 2019 11:22:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1hlauG-0007kC-K0
 for grub-devel@gnu.org; Thu, 11 Jul 2019 11:22:49 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:35402)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hlauG-0007iz-9V
 for grub-devel@gnu.org; Thu, 11 Jul 2019 11:22:48 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54730 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1911450AbfGKPWo (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 11 Jul 2019 17:22:44 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 11 Jul 2019 17:21:43 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>, grub-devel@gnu.org,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH 1/1] lsefisystab: support device tree
Message-ID: <20190711152143.gwjgvnzbzwroeqeg@tomti.i.net-space.pl>
References: <20190706091102.12127-1-xypron.glpk@gmx.de>
 <20190706110605.oytkat3bfpspdoxz@bivouac.eciton.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190706110605.oytkat3bfpspdoxz@bivouac.eciton.net>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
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
X-List-Received-Date: Thu, 11 Jul 2019 15:22:50 -0000

On Sat, Jul 06, 2019 at 12:06:06PM +0100, Leif Lindholm wrote:
> On Sat, Jul 06, 2019 at 11:11:02AM +0200, Heinrich Schuchardt wrote:
> > The device tree may passed by the firmware as UEFI configuration table.
> >
> > Let lsefisystab display a short text and not only the GUID for the device
> > tree.
> >
> > Here is an example output:
> >
> > grub> lsefisystab
> > Address: 0xbff694d8
> > Signature: 5453595320494249 revision: 00020046
> > Vendor: Das U-Boot, Version=20190700
> > 2 tables:
> > 0xbe741000  eb9d2d31-2d88-11d3-9a160090273fc14d   SMBIOS
> > 0x87f00000  b1b621d5-f19c-41a5-830bd9152c69aae0   DEVICE TREE
> >
> > Signed-off-by: Heinrich Schuchardt <xypron.glpk@gmx.de>
>
> Good idea!
> Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

