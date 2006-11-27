Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Godbn-0000La-7O
	for mharc-grub-devel@gnu.org; Mon, 27 Nov 2006 05:21:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Godbk-0000Jg-AN
	for grub-devel@gnu.org; Mon, 27 Nov 2006 05:21:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Godbg-0000I5-TB
	for grub-devel@gnu.org; Mon, 27 Nov 2006 05:21:03 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Godbg-0000HW-7v
	for grub-devel@gnu.org; Mon, 27 Nov 2006 05:21:00 -0500
Received: from [211.150.96.21] (helo=smtp.263.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Godbf-0002DO-S1
	for grub-devel@gnu.org; Mon, 27 Nov 2006 05:21:00 -0500
Received: from [147.2.207.81] (unknown [127.0.0.1])
	by smtp.263.net (Postfix) with ESMTP id B7EA01F9FB8
	for <grub-devel@gnu.org>; Mon, 27 Nov 2006 18:21:02 +0800 (CST)
X-KSVirus-check: 0
From: colyli <colyli@263.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <212696550611270206k3869a96yd4d77be66520dc53@mail.gmail.com>
References: <212696550611221633u6dbbf7acoa56d357a1cd1e1dc@mail.gmail.com>
	<212696550611270206k3869a96yd4d77be66520dc53@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Date: Mon, 27 Nov 2006 18:23:37 +0800
Message-Id: <1164623017.24090.11.camel@colyT43.site>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.0 
Content-Transfer-Encoding: quoted-printable
Subject: Re: how can I boot xp with grub? How to load ntldr?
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
X-List-Received-Date: Mon, 27 Nov 2006 10:21:05 -0000

Wang:

in the grub shell, type:

>chainloader +1
>boot

this will help you to boot the xp. BTW, maybe you need to re-install the
grub in your ubuntu.

Coly

=E5=9C=A8 2006-11-27=E4=B8=80=E7=9A=84 18:06 +0800=EF=BC=8Czhihang wang=E5=
=86=99=E9=81=93=EF=BC=9A
> Nobody?
>=20
> On 11/23/06, zhihang wang <zhihang.wang@gmail.com> wrote:
>         There are something wrong with my mbr information.
>         I installed xp on (hd0,0), ubuntu on (hd0,1). Now I can't boot
>         my pc directly from the hardisk. I can only boot it from my
>         flash (u) disk.
>         Because there is a grub for dos on my flash disk, I can use
>         the grub.=20
>         Then I can type
>         kernel (hd0,1)/vmlinuz root=3D/dev/hda2
>         initrd (hd0,1)/initrd.img
>         boot
>         So that I can boot my pc and entered the ubuntu.
>         But how can I enter the xp?
>         Is it possible?
>        =20
>         --=20
>         Best Regards
>         zhihang wang
>=20
>=20
>=20
> --=20
> Best Regards
> zhihang wang=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



