Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jK3g2-0002iE-2K
	for mharc-grub-devel@gnu.org; Thu, 02 Apr 2020 13:30:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47524)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jK3fz-0002i1-9M
 for grub-devel@gnu.org; Thu, 02 Apr 2020 13:30:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jK3fy-0006lX-CF
 for grub-devel@gnu.org; Thu, 02 Apr 2020 13:30:47 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:48088)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jK3fy-0006gx-1l
 for grub-devel@gnu.org; Thu, 02 Apr 2020 13:30:46 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44102 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1944438AbgDBRaj convert rfc822-to-quoted-printable (ORCPT
 <rfc822;grub-devel@gnu.org>); Thu, 2 Apr 2020 19:30:39 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 2 Apr 2020 19:30:36 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Christian =?iso-8859-1?Q?E=2E_J=F8rgensen?= <cj+grub-devel@engelsted.org>
Cc: grub-devel@gnu.org
Subject: Re: NVMe support
Message-ID: <20200402173036.7dakh6ryhwb3yuqq@tomti.i.net-space.pl>
References: <CADjYd4xo+7KycN4EpeW0xwFTiNc1ha=Ydih86F-RYv-N3r5Agg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <CADjYd4xo+7KycN4EpeW0xwFTiNc1ha=Ydih86F-RYv-N3r5Agg@mail.gmail.com>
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
X-List-Received-Date: Thu, 02 Apr 2020 17:30:48 -0000

On Tue, Mar 31, 2020 at 12:40:23AM +0200, Christian E. J=F8rgensen wrot=
e:
> Am I correct in assuming that GRUB relies on something like a BIOS fo=
r
> support of NVMe devices? I'm running coreboot with GRUB as the payloa=
d
> (on amd64 hardware) and GRUB does not seem to detect my NVMe device.
>
> If I use SeaBIOS instead of GRUB as the coreboot payload, then SeaBIO=
S
> detects the NVMe device without issue.

In general GRUB tries to use BIOS/EFI/firmware calls to access all
devices. However, it also contains some drivers for devices which are
not accessible via BIOS/EFI/firmware or you find that BIOS/EFI/firmware
is buggy in one way or another and you have to use the GRUB's own drive=
r
to access those devices, e.g. AHCI.

Daniel

