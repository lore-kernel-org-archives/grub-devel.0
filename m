Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aUja4-00082l-6E
	for mharc-grub-devel@gnu.org; Sat, 13 Feb 2016 18:26:24 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38409)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1aUja2-00081n-3K
	for grub-devel@gnu.org; Sat, 13 Feb 2016 18:26:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1aUjZx-0002vb-2l
	for grub-devel@gnu.org; Sat, 13 Feb 2016 18:26:22 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:20263)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1aUjZw-0002ry-QA
	for grub-devel@gnu.org; Sat, 13 Feb 2016 18:26:16 -0500
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u1DNQCIP016660
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Sat, 13 Feb 2016 23:26:13 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0021.oracle.com (8.13.8/8.13.8) with ESMTP id u1DNQCZj009497
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL)
	for <grub-devel@gnu.org>; Sat, 13 Feb 2016 23:26:12 GMT
Received: from abhmp0007.oracle.com (abhmp0007.oracle.com [141.146.116.13])
	by aserv0122.oracle.com (8.13.8/8.13.8) with ESMTP id u1DNQBm4021088
	for <grub-devel@gnu.org>; Sat, 13 Feb 2016 23:26:12 GMT
Received: from dhcp-amer-vpn-rmdc-anyconnect-10-159-109-233.vpn.oracle.com
	(/10.159.109.233) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Sat, 13 Feb 2016 15:26:11 -0800
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 8.2 \(2104\))
Subject: Re: [PATCH] sparc64: OBP available region contains grub. Start at
	grub_phys_end
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <CAEaD8JPXO7=sFyua_Va1gBv5N7zOGhAuXLwezf=4150icqL22g@mail.gmail.com>
Date: Sat, 13 Feb 2016 16:26:19 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <6D95CA78-B6CC-4D9E-BC5B-D8CDE0477A39@oracle.com>
References: <1455312923-166743-1-git-send-email-eric.snowberg@oracle.com>
	<56BEBF61.8040205@gmail.com>
	<828E6F6D-D06F-4611-9F49-C51403B862AC@oracle.com>
	<CAEaD8JPXO7=sFyua_Va1gBv5N7zOGhAuXLwezf=4150icqL22g@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.2104)
X-Source-IP: aserv0021.oracle.com [141.146.126.233]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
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
X-List-Received-Date: Sat, 13 Feb 2016 23:26:23 -0000


> On Feb 13, 2016, at 9:06 AM, Vladimir 'phcoder' Serbinenko =
<phcoder@gmail.com> wrote:
>=20
>=20
>=20
> Le Sat, Feb 13, 2016 =C3=A0 5:03 PM, Eric Snowberg =
<eric.snowberg@oracle.com> a =C3=A9crit :
>=20
> > On Feb 12, 2016, at 10:30 PM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
> >
> > 13.02.2016 00:35, Eric Snowberg =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> >> OBP available region contains grub. Start at grub_phys_end.
> >>
> >> This prevents a problem where grub was being overwritten since
> >> grub_phys_start does not start at a zero offset within the memory
> >> map.
> >>
> >> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
> >> ---
> >> grub-core/loader/sparc64/ieee1275/linux.c |   16 ++++++++--------
> >> 1 files changed, 8 insertions(+), 8 deletions(-)
> >>
> >> diff --git a/grub-core/loader/sparc64/ieee1275/linux.c =
b/grub-core/loader/sparc64/ieee1275/linux.c
> >> index d44d7a1..67ef048 100644
> >> --- a/grub-core/loader/sparc64/ieee1275/linux.c
> >> +++ b/grub-core/loader/sparc64/ieee1275/linux.c
> >> @@ -203,20 +203,20 @@ alloc_phys_choose (grub_uint64_t addr, =
grub_uint64_t len,
> >>   if (addr + ctx->size >=3D end)
> >>     return 0;
> >>
> >> -  if (addr >=3D grub_phys_start && addr < grub_phys_end)
> >> -    {
> >> -      addr =3D ALIGN_UP (grub_phys_end, FOUR_MB);
> >> -      if (addr + ctx->size >=3D end)
> >> -    return 0;
> >> -    }
> >> -  if ((addr + ctx->size) >=3D grub_phys_start
> >> -      && (addr + ctx->size) < grub_phys_end)
> >> +  /* OBP available region contains grub. Start at grub_phys_end. =
*/
> >> +  /* grub_phys_start does not start at the beginning of the memory =
region */
> >> +  if ((grub_phys_start >=3D addr && grub_phys_end < end) ||
> >> +      (addr > grub_phys_start && addr < grub_phys_end))
> >
> > What about
> >
> > a) overlapping regions?
> >
> > addr < grub_phys_start < end < grub_phys_end
> >
> > b) is is possible for requested region to fit before grub?
> >
> > addr < end < grub_phys_start
> >
>=20
> On SPARC, there is always an 8k offset from the beginning of memory to =
grub_phys_start. I had intentionally skipped this memory for the 2 cases =
above.
>=20
> Isn't this an internal implementation detail of OBP? It has to be 8k =
in virtual memory but why does it have to be in physical memory?=20
>=20

My understanding is this is OBP=E2=80=99s internal implementation, I=E2=80=
=99m not sure the history behind it.  I=E2=80=99ve verified this is the =
same on 10 year old hardware as it is on current generation hardware.  =
This bug (that this patch fixes) will only show up on older machines =
though, since there is typically only one large memory map.  The newer =
machines don=E2=80=99t see this do to the way grub_machine_mmap_iterate =
finds available memory.  The newer machines hit the other memory bug for =
which I submitted a patch.

> >>     {
> >>       addr =3D ALIGN_UP (grub_phys_end, FOUR_MB);
> >>       if (addr + ctx->size >=3D end)
> >>      return 0;
> >>     }
> >>
> >> +  grub_dprintf("loader",
> >> +    "addr =3D 0x%lx grub_phys_start =3D 0x%lx grub_phys_end =3D =
0x%lx\n",
> >> +    addr, grub_phys_start, grub_phys_end);
> >> +
> >>   if (loaded)
> >>     {
> >>       grub_addr_t linux_end =3D ALIGN_UP (linux_paddr + linux_size, =
FOUR_MB);
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


