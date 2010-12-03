Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1POJwc-00027J-DI
	for mharc-grub-devel@gnu.org; Thu, 02 Dec 2010 19:56:14 -0500
Received: from [140.186.70.92] (port=59186 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1POJwZ-00026s-Ed
	for grub-devel@gnu.org; Thu, 02 Dec 2010 19:56:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1POJwY-0003UR-AO
	for grub-devel@gnu.org; Thu, 02 Dec 2010 19:56:11 -0500
Received: from rcsinet10.oracle.com ([148.87.113.121]:27236)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1POJwY-0003U5-5A
	for grub-devel@gnu.org; Thu, 02 Dec 2010 19:56:10 -0500
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	oB30u7NP010682
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 3 Dec 2010 00:56:09 GMT
Received: from acsmt354.oracle.com (acsmt354.oracle.com [141.146.40.154])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	oB30EiSN030218 for <grub-devel@gnu.org>; Fri, 3 Dec 2010 00:56:06 GMT
Received: from abhmt020.oracle.com by acsmt354.oracle.com
	with ESMTP id 822578471291337694; Thu, 02 Dec 2010 16:54:54 -0800
Received: from bergsoft (/129.153.3.87)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 02 Dec 2010 16:54:54 -0800
Date: Thu, 2 Dec 2010 16:53:57 -0800 (PST)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4CF8121D.6000507@oracle.com>
Message-ID: <alpine.GSO.2.00.1012021651150.101625@oretfbsg.ybpny>
References: <4CF66EFE.4030400@gmail.com> <4CF7B02F.1020105@gmail.com>
	<alpine.GSO.2.00.1012021312070.101625@oretfbsg.ybpny>
	<20101202212920.GX21862@riva.ucam.org>
	<4CF8121D.6000507@oracle.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: MULTIPART/MIXED;
	BOUNDARY="-559023410-804376860-1291337639=:101625"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Error building grub-emu (gnulib/progname.c)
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
X-List-Received-Date: Fri, 03 Dec 2010 00:56:12 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

---559023410-804376860-1291337639=:101625
Content-Type: TEXT/PLAIN; charset=ISO-8859-7; format=flowed
Content-Transfer-Encoding: QUOTED-PRINTABLE

Hi,

  While trying to build grub-emu, I hit this:

/usr/gcc/4.3/bin/gcc -DHAVE_CONFIG_H -I. -I../../grub-core -I..  -Wall -W -=
I../../include -I../include  -DGRUB_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DI386_E=
MU -DGRUB_FILE=3D\"gnulib/progname.c\" -I. -I../../grub-core -I.. -I../.. -=
I../../include -I../include   -I../grub-core/gnulib -I../../grub-core/gnuli=
b  -I/usr/sfw/include -Os -Wall -W -Wshadow -Wpointer-arith -Wmissing-proto=
types -Wundef -Wstrict-prototypes -g -falign-jumps=3D1 -falign-loops=3D1 -f=
align-functions=3D1 -mno-mmx -mno-sse -mno-sse2 -mno-3dnow -fno-common -m32=
 -fno-stack-protector -mno-stack-arg-probe -Werror -DUSE_ASCII_FAILBACK=3D1=
 -DHAVE_UNIFONT_WIDTHSPEC=3D1         -ffreestanding -fno-common -Wno-undef=
 -Wno-sign-compare -Wno-unused -Wno-unused-parameter   -MT gnulib/kernel_ex=
ec-progname.o -MD -MP -MF gnulib/.deps-core/kernel_exec-progname.Tpo -c -o =
gnulib/kernel_exec-progname.o `test -f 'gnulib/progname.c' || echo '../../g=
rub-core/'`gnulib/progname.c
In file included from ../../grub-core/gnulib/progname.c:28:
=2E./grub-core/gnulib/string.h:456: error: expected =A1;=A2, =A1,=A2 or =A1=
)=A2 before =A1__dest=A2

  The offending line:
_GL_FUNCDECL_SYS (mempcpy, void *,
                   (void *restrict __dest, void const *restrict __src,
                    size_t __n)
                   _GL_ARG_NONNULL ((1, 2)));

  uses the restrict keyword, which is not enabled by default with GCC 4.3.3=
,=20
which I'm using.  Adding -std=3Dc99 allowed this to compile.  So, a configu=
re=20
test should be added to enable this flag for versions of GCC that we suppor=
t,=20
but that do not enable c99 keywords by default.

  Thanks,
  --S

---559023410-804376860-1291337639=:101625--

