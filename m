Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1POK9h-0004fK-0e
	for mharc-grub-devel@gnu.org; Thu, 02 Dec 2010 20:09:45 -0500
Received: from [140.186.70.92] (port=44860 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1POK9e-0004eD-OS
	for grub-devel@gnu.org; Thu, 02 Dec 2010 20:09:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1POK9d-0006TE-Ee
	for grub-devel@gnu.org; Thu, 02 Dec 2010 20:09:42 -0500
Received: from rcsinet10.oracle.com ([148.87.113.121]:24694)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1POK9d-0006Sv-6i
	for grub-devel@gnu.org; Thu, 02 Dec 2010 20:09:41 -0500
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	oB319cci027779
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 3 Dec 2010 01:09:40 GMT
Received: from acsmt355.oracle.com (acsmt355.oracle.com [141.146.40.155])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	oB30eh4g032094 for <grub-devel@gnu.org>; Fri, 3 Dec 2010 01:09:36 GMT
Received: from abhmt007.oracle.com by acsmt355.oracle.com
	with ESMTP id 839508151291338504; Thu, 02 Dec 2010 17:08:24 -0800
Received: from kasha (/10.1.48.74) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 02 Dec 2010 17:08:23 -0800
Date: Thu, 2 Dec 2010 17:07:28 -0800 (PST)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <alpine.GSO.2.00.1012021651150.101625@oretfbsg.ybpny>
Message-ID: <alpine.GSO.2.00.1012021706380.101625@oretfbsg.ybpny>
References: <4CF66EFE.4030400@gmail.com> <4CF7B02F.1020105@gmail.com>
	<alpine.GSO.2.00.1012021312070.101625@oretfbsg.ybpny>
	<20101202212920.GX21862@riva.ucam.org>
	<4CF8121D.6000507@oracle.com>
	<alpine.GSO.2.00.1012021651150.101625@oretfbsg.ybpny>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: MULTIPART/MIXED;
	BOUNDARY="-559023410-1825833721-1291338448=:101625"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Error building grub-emu (gnulib/progname.c)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 03 Dec 2010 01:09:44 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

---559023410-1825833721-1291338448=:101625
Content-Type: TEXT/PLAIN; charset=ISO-8859-7; format=flowed
Content-Transfer-Encoding: QUOTED-PRINTABLE


   Trying that led to a number of other build failures (in grub-core/fs), s=
o=20
this needs to be better thought out.

  --S

Quoting Seth Goldberg, who wrote the following on Thu, 2 Dec 2010:

> Hi,
>
> While trying to build grub-emu, I hit this:
>
> /usr/gcc/4.3/bin/gcc -DHAVE_CONFIG_H -I. -I../../grub-core -I..  -Wall -W=
=20
> -I../../include -I../include  -DGRUB_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DI38=
6_EMU=20
> -DGRUB_FILE=3D\"gnulib/progname.c\" -I. -I../../grub-core -I.. -I../..=20
> -I../../include -I../include   -I../grub-core/gnulib -I../../grub-core/gn=
ulib=20
> -I/usr/sfw/include -Os -Wall -W -Wshadow -Wpointer-arith -Wmissing-protot=
ypes=20
> -Wundef -Wstrict-prototypes -g -falign-jumps=3D1 -falign-loops=3D1=20
> -falign-functions=3D1 -mno-mmx -mno-sse -mno-sse2 -mno-3dnow -fno-common =
-m32=20
> -fno-stack-protector -mno-stack-arg-probe -Werror -DUSE_ASCII_FAILBACK=3D=
1=20
> -DHAVE_UNIFONT_WIDTHSPEC=3D1         -ffreestanding -fno-common -Wno-unde=
f=20
> -Wno-sign-compare -Wno-unused -Wno-unused-parameter   -MT=20
> gnulib/kernel_exec-progname.o -MD -MP -MF=20
> gnulib/.deps-core/kernel_exec-progname.Tpo -c -o=20
> gnulib/kernel_exec-progname.o `test -f 'gnulib/progname.c' || echo=20
> '../../grub-core/'`gnulib/progname.c
> In file included from ../../grub-core/gnulib/progname.c:28:
> ../grub-core/gnulib/string.h:456: error: expected =A1;=A2, =A1,=A2 or =A1=
)=A2 before=20
> =A1__dest=A2
>
> The offending line:
> _GL_FUNCDECL_SYS (mempcpy, void *,
>                  (void *restrict __dest, void const *restrict __src,
>                   size_t __n)
>                  _GL_ARG_NONNULL ((1, 2)));
>
> uses the restrict keyword, which is not enabled by default with GCC 4.3.3=
,=20
> which I'm using.  Adding -std=3Dc99 allowed this to compile.  So, a confi=
gure=20
> test should be added to enable this flag for versions of GCC that we supp=
ort,=20
> but that do not enable c99 keywords by default.
>
> Thanks,
> --S
>
---559023410-1825833721-1291338448=:101625--

