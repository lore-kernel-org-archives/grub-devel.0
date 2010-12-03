Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1POKUL-0001MI-Ih
	for mharc-grub-devel@gnu.org; Thu, 02 Dec 2010 20:31:05 -0500
Received: from [140.186.70.92] (port=41204 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1POKUJ-0001Lr-5m
	for grub-devel@gnu.org; Thu, 02 Dec 2010 20:31:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1POKUH-0003DG-OG
	for grub-devel@gnu.org; Thu, 02 Dec 2010 20:31:03 -0500
Received: from rcsinet10.oracle.com ([148.87.113.121]:46392)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1POKUH-0003Cm-Fv
	for grub-devel@gnu.org; Thu, 02 Dec 2010 20:31:01 -0500
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	oB31UxnW022064
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 3 Dec 2010 01:31:00 GMT
Received: from acsmt354.oracle.com (acsmt354.oracle.com [141.146.40.154])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	oB2JpGcb019134 for <grub-devel@gnu.org>; Fri, 3 Dec 2010 01:30:57 GMT
Received: from abhmt016.oracle.com by acsmt354.oracle.com
	with ESMTP id 822633381291339840; Thu, 02 Dec 2010 17:30:40 -0800
Received: from bergsoft (/129.153.3.87)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 02 Dec 2010 17:30:39 -0800
Date: Thu, 2 Dec 2010 17:29:44 -0800 (PST)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <alpine.GSO.2.00.1012021706380.101625@oretfbsg.ybpny>
Message-ID: <alpine.GSO.2.00.1012021721200.101625@oretfbsg.ybpny>
References: <4CF66EFE.4030400@gmail.com> <4CF7B02F.1020105@gmail.com>
	<alpine.GSO.2.00.1012021312070.101625@oretfbsg.ybpny>
	<20101202212920.GX21862@riva.ucam.org>
	<4CF8121D.6000507@oracle.com>
	<alpine.GSO.2.00.1012021651150.101625@oretfbsg.ybpny>
	<alpine.GSO.2.00.1012021706380.101625@oretfbsg.ybpny>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: MULTIPART/MIXED;
	BOUNDARY="-559023410-391633927-1291339784=:101625"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Another error building grub-emu (gnulib/error.c)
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
X-List-Received-Date: Fri, 03 Dec 2010 01:31:04 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

---559023410-391633927-1291339784=:101625
Content-Type: TEXT/PLAIN; charset=ISO-8859-7; format=flowed
Content-Transfer-Encoding: QUOTED-PRINTABLE



/usr/gcc/4.3/bin/gcc -DHAVE_CONFIG_H -I. -I../../grub-core -I..  -Wall -W=
=20
-I../../include -I../include  -DGRUB_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DI386_=
EMU=20
-DGRUB_FILE=3D\"gnulib/error.c\" -I. -I../../grub-core -I.. -I../..=20
-I../../include -I../include   -I../grub-core/gnulib -I../../grub-core/gnul=
ib=20
-I/usr/sfw/include -Os -Wall -W -Wshadow -Wpointer-arith -Wmissing-prototyp=
es=20
-Wundef -Wstrict-prototypes -g -falign-jumps=3D1 -falign-loops=3D1=20
-falign-functions=3D1 -mno-mmx -mno-sse -mno-sse2 -mno-3dnow -fno-common -m=
32=20
-fno-stack-protector -mno-stack-arg-probe -Werror -DUSE_ASCII_FAILBACK=3D1=
=20
-DHAVE_UNIFONT_WIDTHSPEC=3D1         -ffreestanding -fno-common -Wno-undef=
=20
-Wno-sign-compare -Wno-unused -Wno-unused-parameter   -MT=20
gnulib/kernel_exec-error.o -MD -MP -MF gnulib/.deps-core/kernel_exec-error.=
Tpo=20
-c -o gnulib/kernel_exec-error.o `test -f 'gnulib/error.c' || echo=20
'../../grub-core/'`gnulib/error.c
In file included from ../grub-core/gnulib/unistd.h:98,
                  from ../../grub-core/gnulib/error.c:89:
=2E./grub-core/gnulib/getopt.h:195: error: redefinition of =A1struct option=
=A2


  Because the struct option in the GNULIB getopt.h is clashing with that=20
defined in /usr/include/getopt.h.

  --S
---559023410-391633927-1291339784=:101625--

