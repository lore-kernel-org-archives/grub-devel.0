Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hP2fW-00069q-33
	for mharc-grub-devel@gnu.org; Fri, 10 May 2019 06:22:22 -0400
Received: from eggs.gnu.org ([209.51.188.92]:55897)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hP2fU-00068h-2h
	for grub-devel@gnu.org; Fri, 10 May 2019 06:22:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hP2fT-0003l3-3F
	for grub-devel@gnu.org; Fri, 10 May 2019 06:22:20 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38704)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hP2fS-0003eI-OZ
	for grub-devel@gnu.org; Fri, 10 May 2019 06:22:19 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34014 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1905265AbfEJKWE (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 10 May 2019 12:22:04 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 10 May 2019 12:22:01 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Mathieu Malaterre <malat@debian.org>,
	Frank Scheiner <frank.scheiner@web.de>, eric.snowberg@oracle.com
Subject: Re: Extend grub-ofpathname to behaves like yaboot/ofpath on PowerPC
	system
Message-ID: <20190510102201.22ixqmhsvygi2kih@tomti.i.net-space.pl>
References: <CA+7wUszRX-vYrTyxSYSPfyaE=+s8GX8wi=TbE5uewq45xSVZCw@mail.gmail.com>
	<15f48fca-354c-0a32-5aa1-5fecac2df441@physik.fu-berlin.de>
	<ed50881c-af25-5949-84c6-e4772a70eb67@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ed50881c-af25-5949-84c6-e4772a70eb67@physik.fu-berlin.de>
User-Agent: NeoMutt/20170113 (1.7.2)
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
X-List-Received-Date: Fri, 10 May 2019 10:22:21 -0000

CC-ing Eric.

On Wed, May 08, 2019 at 10:10:35PM +0200, John Paul Adrian Glaubitz wrote:
> On 5/3/19 9:57 AM, John Paul Adrian Glaubitz wrote:
> >> We also do understand that name can be safely omitted as the device is
> >> actually getting located by
> >> its address. Therefore, these two paths refer to the same device:
> >>
> >> /pci@f4000000/ata-6@d/disk@0:b
> >>
> >> /@f4000000/@d/@0:b
> >>
> >> However for the PowerMac we tested it on, only the second form has
> >> been found to be accepted.
> >
> > Thanks for the detailed explanation and for investigating this! Much
> > appreciated.
> >
> >> How best should we provide you with a patch (the current one is kind
> >> of a hack)? Should we extend grub-ofpathname to take a new parameter
> >> (eg. `--omit-names`) and decide to print or not the name, would that
> >> be acceptable ?
> >
> > This sounds like a very reasonable approach. Let's use either that or
> > maybe query OpenFirmware whether we're running on a PowerMac, if that's
> > somehow possible.
>
> Any comments from Daniel or Vladimir? Would be great to get this fixed
> before the 2.04 release comes out. GRUB itself works perfectly fine on
> PowerMacs but due to the grub-ofpathname tool being unreliable, we currently
> need to rely on external tools to determine the proper open firmware device
> path.

How long it will take? I do not want to hold release any longer.

And I would like to hear Eric's opinion here.

Daniel

