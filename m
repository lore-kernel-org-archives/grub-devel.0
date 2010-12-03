Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1POKMO-0007dO-JR
	for mharc-grub-devel@gnu.org; Thu, 02 Dec 2010 20:22:52 -0500
Received: from [140.186.70.92] (port=56937 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1POKMM-0007dI-FA
	for grub-devel@gnu.org; Thu, 02 Dec 2010 20:22:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1POKML-0000eR-7X
	for grub-devel@gnu.org; Thu, 02 Dec 2010 20:22:50 -0500
Received: from rcsinet10.oracle.com ([148.87.113.121]:29827)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1POKML-0000eI-0E
	for grub-devel@gnu.org; Thu, 02 Dec 2010 20:22:49 -0500
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	oB31MjRN011810
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 3 Dec 2010 01:22:47 GMT
Received: from acsmt354.oracle.com (acsmt354.oracle.com [141.146.40.154])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	oB26dNHF008727 for <grub-devel@gnu.org>; Fri, 3 Dec 2010 01:22:44 GMT
Received: from abhmt015.oracle.com by acsmt355.oracle.com
	with ESMTP id 822617651291339303; Thu, 02 Dec 2010 17:21:43 -0800
Received: from bergsoft (/129.153.3.87)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 02 Dec 2010 17:21:43 -0800
Date: Thu, 2 Dec 2010 17:20:47 -0800 (PST)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <alpine.GSO.2.00.1012021706380.101625@oretfbsg.ybpny>
Message-ID: <alpine.GSO.2.00.1012021715390.101625@oretfbsg.ybpny>
References: <4CF66EFE.4030400@gmail.com> <4CF7B02F.1020105@gmail.com>
	<alpine.GSO.2.00.1012021312070.101625@oretfbsg.ybpny>
	<20101202212920.GX21862@riva.ucam.org>
	<4CF8121D.6000507@oracle.com>
	<alpine.GSO.2.00.1012021651150.101625@oretfbsg.ybpny>
	<alpine.GSO.2.00.1012021706380.101625@oretfbsg.ybpny>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: MULTIPART/MIXED;
	BOUNDARY="-559023410-766209379-1291339248=:101625"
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
X-List-Received-Date: Fri, 03 Dec 2010 01:22:51 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

---559023410-766209379-1291339248=:101625
Content-Type: TEXT/PLAIN; charset=ISO-8859-7; format=flowed
Content-Transfer-Encoding: QUOTED-PRINTABLE


Adding:

#if __STDC_VERSION__ >=3D 199901L
_GL_FUNCDECL_SYS (mempcpy, void *,
                   (void *restrict __dest, void const *restrict __src,
                    size_t __n)
                   _GL_ARG_NONNULL ((1, 2)));
#else
_GL_FUNCDECL_SYS (mempcpy, void *,
                   (void *__dest, void const *__src,
                    size_t __n)
                   _GL_ARG_NONNULL ((1, 2)));
#endif


  Seems to get me around it, but it's a bit of a hack (since it doesn't=20
address other declarations in the same file that include restrict)  #defini=
ng=20
restrict won't work either because the restrict text is inside a parameter =
to=20
another macro expansion.

  --S

Quoting Seth Goldberg, who wrote the following on Thu, 2 Dec 2010:

>
>  Trying that led to a number of other build failures (in grub-core/fs), s=
o=20
> this needs to be better thought out.
>
> --S
>
> Quoting Seth Goldberg, who wrote the following on Thu, 2 Dec 2010:
>
>> Hi,
>>=20
>> While trying to build grub-emu, I hit this:
>>=20
>> /usr/gcc/4.3/bin/gcc -DHAVE_CONFIG_H -I. -I../../grub-core -I..  -Wall -=
W=20
>> -I../../include -I../include  -DGRUB_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DI3=
86_EMU=20
>> -DGRUB_FILE=3D\"gnulib/progname.c\" -I. -I../../grub-core -I.. -I../..=
=20
>> -I../../include -I../include   -I../grub-core/gnulib=20
>> -I../../grub-core/gnulib -I/usr/sfw/include -Os -Wall -W -Wshadow=20
>> -Wpointer-arith -Wmissing-prototypes -Wundef -Wstrict-prototypes -g=20
>> -falign-jumps=3D1 -falign-loops=3D1 -falign-functions=3D1 -mno-mmx -mno-=
sse=20
>> -mno-sse2 -mno-3dnow -fno-common -m32 -fno-stack-protector=20
>> -mno-stack-arg-probe -Werror -DUSE_ASCII_FAILBACK=3D1=20
>> -DHAVE_UNIFONT_WIDTHSPEC=3D1         -ffreestanding -fno-common -Wno-und=
ef=20
>> -Wno-sign-compare -Wno-unused -Wno-unused-parameter   -MT=20
>> gnulib/kernel_exec-progname.o -MD -MP -MF=20
>> gnulib/.deps-core/kernel_exec-progname.Tpo -c -o=20
>> gnulib/kernel_exec-progname.o `test -f 'gnulib/progname.c' || echo=20
>> '../../grub-core/'`gnulib/progname.c
>> In file included from ../../grub-core/gnulib/progname.c:28:
>> ../grub-core/gnulib/string.h:456: error: expected =A1;=A2, =A1,=A2 or =
=A1)=A2 before=20
>> =A1__dest=A2
>>=20
>> The offending line:
>> _GL_FUNCDECL_SYS (mempcpy, void *,
>>                  (void *restrict __dest, void const *restrict __src,
>>                   size_t __n)
>>                  _GL_ARG_NONNULL ((1, 2)));
>>=20
>> uses the restrict keyword, which is not enabled by default with GCC 4.3.=
3,=20
>> which I'm using.  Adding -std=3Dc99 allowed this to compile.  So, a conf=
igure=20
>> test should be added to enable this flag for versions of GCC that we=20
>> support, but that do not enable c99 keywords by default.
>>=20
>> Thanks,
>> --S
>
---559023410-766209379-1291339248=:101625--

