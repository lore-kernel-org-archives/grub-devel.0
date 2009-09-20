Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MpJxm-0003dq-1s
	for mharc-grub-devel@gnu.org; Sun, 20 Sep 2009 06:48:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MpJxf-0003bW-HJ
	for grub-devel@gnu.org; Sun, 20 Sep 2009 06:48:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MpJxX-0003a0-G6
	for grub-devel@gnu.org; Sun, 20 Sep 2009 06:48:04 -0400
Received: from [199.232.76.173] (port=43867 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MpJxW-0003Zj-9F
	for grub-devel@gnu.org; Sun, 20 Sep 2009 06:47:58 -0400
Received: from moutng.kundenserver.de ([212.227.17.9]:59603)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MpJxV-0006wX-M8
	for grub-devel@gnu.org; Sun, 20 Sep 2009 06:47:58 -0400
Received: from [85.180.4.101] (e180004101.adsl.alicedsl.de [85.180.4.101])
	by mrelayeu.kundenserver.de (node=mrbap0) with ESMTP (Nemesis)
	id 0MKsym-1MpJxU03P4-000QHY; Sun, 20 Sep 2009 12:47:56 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <C61E4962-C4DE-403D-BD12-465678F040A4@zetam.org>
References: <C61E4962-C4DE-403D-BD12-465678F040A4@zetam.org>
Content-Type: text/plain; charset="UTF-8"
Date: Sun, 20 Sep 2009 12:47:55 +0200
Message-Id: <1253443675.2803.2.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.92 
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V01U2FsdGVkX19RkJpqSbPtnwfkMaepWSRo2+uQvDbv3VqwuYq
	ZRrao1qSbRQzOKcq05EGcSoYeK3VurzzgUBGxvrcXlkWKRNefA
	3bY0MprdiedaGg5TQGhD5/T4BkcZXXd
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [Report] Can't compile grub on OSX
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 20 Sep 2009 10:48:08 -0000

Am Sonntag, den 20.09.2009, 12:44 +0200 schrieb Yves Blusseau:
> Hi,
>=20
> the mainstream didn't compile on OSX:
>=20
> gcc-4.2 -Iloader/i386 -I./loader/i386 -I. -I./include -I./include -=20
> Wall -W  -Wall -W -Wshadow -Wpointer-arith -Wmissing-=20
> prototypes                  -Wundef -Wstrict-prototypes -g -Os -falign-=20
> jumps=3D1 -falign-loops=3D1 -falign-functions=3D1 -DAPPLE_CC=3D1 -fnested=
-=20
> functions -m32 -fno-stack-protector -mno-stack-arg-probe -Werror -fno-=20
> builtin -mrtd -mregparm=3D3 -m32 -MD -c -o bsd_mod-loader_i386_bsd32.o =20
> loader/i386/bsd32.c
> cc1: warnings being treated as errors
> loader/i386/bsdXX.c: In function =E2=80=98grub_freebsd_load_elf_meta32=E2=
=80=99:
> loader/i386/bsdXX.c:226: warning: =E2=80=98shdr=E2=80=99 may be used unin=
itialized in =20
> this function
> make: *** [bsd_mod-loader_i386_bsd32.o] Error 1
>=20
>=20

Then just use ./configure --disable-werror


--=20
Felix Zielcke
Proud Debian Maintainer



