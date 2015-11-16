Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZyQLk-0008Bn-Hh
	for mharc-grub-devel@gnu.org; Mon, 16 Nov 2015 15:26:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50615)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jgross@suse.com>) id 1ZyGrz-0002w1-Ot
	for grub-devel@gnu.org; Mon, 16 Nov 2015 05:18:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jgross@suse.com>) id 1ZyGrw-0000J6-KR
	for grub-devel@gnu.org; Mon, 16 Nov 2015 05:18:43 -0500
Received: from mx2.suse.de ([195.135.220.15]:33417)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jgross@suse.com>) id 1ZyGrw-0000It-Eo
	for grub-devel@gnu.org; Mon, 16 Nov 2015 05:18:40 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay1.suse.de (charybdis-ext.suse.de [195.135.220.254])
	by mx2.suse.de (Postfix) with ESMTP id 86402AAB2;
	Mon, 16 Nov 2015 10:18:16 +0000 (UTC)
Subject: Re: [PATCH 0/6] grub-xen: support booting huge pv-domains
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <1446443495-10376-1-git-send-email-jgross@suse.com>
	<56496DD2.4090405@suse.com>
	<CAEaD8JPKd6D6a6LsjYKBVLrpktTPFWnB0iBM0U5uV-mHBHA5fg@mail.gmail.com>
From: Juergen Gross <jgross@suse.com>
Message-ID: <5649AD73.9070808@suse.com>
Date: Mon, 16 Nov 2015 11:18:27 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.3.0
MIME-Version: 1.0
In-Reply-To: <CAEaD8JPKd6D6a6LsjYKBVLrpktTPFWnB0iBM0U5uV-mHBHA5fg@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic]
X-Received-From: 195.135.220.15
Cc: The development of GRUB 2 <grub-devel@gnu.org>, xen-devel@lists.xen.org
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 16 Nov 2015 10:18:44 -0000

On 16/11/15 08:08, Vladimir 'phcoder' Serbinenko wrote:
> Sorry for delay. Just this patch series is more difficult to review for
> me but I'm definitely not ignoring it. I'll try to get to it this week

Thanks for the reply. I just wanted to be sure the patches aren't
bitrotting in some spam folder.


Juergen

>=20
> Le 16 nov. 2015 6:47 AM, "Juergen Gross" <jgross@suse.com
> <mailto:jgross@suse.com>> a =C3=A9crit :
>=20
>     On 02/11/15 06:51, Juergen Gross wrote:
>     > The Xen hypervisor supports starting a dom0 with large memory (up=
 to
>     > the TB range) by not including the initrd and p2m list in the ini=
tial
>     > kernel mapping. Especially the p2m list can grow larger than the
>     > available virtual space in the initial mapping.
>     >
>     > The started kernel is indicating the support of each feature via
>     > elf notes.
>     >
>     > This series enables grub-xen to do the same as the hypervisor.
>     >
>     > Tested with:
>     > - 32 bit domU (kernel not supporting unmapped initrd)
>     > - 32 bit domU (kernel supporting unmapped initrd)
>     > - 1 GB 64 bit domU (kernel supporting unmapped initrd, not p2m)
>     > - 1 GB 64 bit domU (kernel supporting unmapped initrd and p2m)
>     > - 900GB 64 bit domU (kernel supporting unmapped initrd and p2m)
>     >
>     >
>     > Juergen Gross (6):
>     >   xen: factor out p2m list allocation into separate function
>     >   xen: factor out allocation of special pages into separate funct=
ion
>     >   xen: factor out allocation of page tables into separate functio=
n
>     >   xen: add capability to load initrd outside of initial mapping
>     >   xen: modify page table construction
>     >   xen: add capability to load p2m list outside of kernel mapping
>     >
>     >  grub-core/lib/i386/xen/relocator.S   |  47 ++--
>     >  grub-core/lib/x86_64/xen/relocator.S |  41 ++-
>     >  grub-core/lib/xen/relocator.c        |  22 +-
>     >  grub-core/loader/i386/xen.c          | 521
>     +++++++++++++++++++++++++----------
>     >  grub-core/loader/i386/xen_fileXX.c   |   7 +
>     >  include/grub/xen/relocator.h         |   6 +-
>     >  include/grub/xen_file.h              |   3 +
>     >  7 files changed, 446 insertions(+), 201 deletions(-)
>     >
>=20
>     I'd really appreciate some kind of reaction.
>=20
>     Is the general approach acceptable?
>=20
>=20
>     Juergen
>=20


