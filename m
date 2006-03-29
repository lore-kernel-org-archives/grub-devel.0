Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FOj6N-0006gq-Ri
	for mharc-grub-devel@gnu.org; Wed, 29 Mar 2006 17:25:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FOj6L-0006gj-Ll
	for grub-devel@gnu.org; Wed, 29 Mar 2006 17:25:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FOj6I-0006gX-S0
	for grub-devel@gnu.org; Wed, 29 Mar 2006 17:25:16 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FOj6I-0006gU-Ng
	for grub-devel@gnu.org; Wed, 29 Mar 2006 17:25:14 -0500
Received: from [212.71.128.78] (helo=drak.ucw.cz)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FOj8L-0000u3-4X
	for grub-devel@gnu.org; Wed, 29 Mar 2006 17:27:21 -0500
Received: from drak.ucw.cz (localhost [127.0.0.1])
	by drak.ucw.cz (Postfix) with ESMTP id D934F8F
	for <grub-devel@gnu.org>; Thu, 30 Mar 2006 00:25:12 +0200 (CEST)
Received: from 213.192.3.1 (SquirrelMail authenticated user ebik)
	by drak.ucw.cz with HTTP; Thu, 30 Mar 2006 00:25:12 +0200 (CEST)
Message-ID: <1170.213.192.3.1.1143671112.squirrel@drak.ucw.cz>
In-Reply-To: <1143670279.4280.8.camel@ir2ip.net>
References: <1143670279.4280.8.camel@ir2ip.net>
Date: Thu, 30 Mar 2006 00:25:12 +0200 (CEST)
From: =?iso-8859-2?Q?Tom=E1=B9_Ebenlendr?= <ebik@drak.ucw.cz>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.4.4
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-2
X-Priority: 3 (Normal)
Importance: Normal
Content-Transfer-Encoding: quoted-printable
Subject: Re: hd cloning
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
X-List-Received-Date: Wed, 29 Mar 2006 22:25:18 -0000

On i386 are several things that may lead to fail...

First you should use same computer (only replace HD), if this does not
work (with unchanged bios setup), then it cannot work on other computer.
(I mention this, because you don't write that you use it on one computer.=
)

Second, bios must access HD with same parameters in bios, i.e. same mode
(LBA/CHS/LARGE) and same number of sectors/heads/cylinders (!This may be
different than how linux sees this numbers!).

I think that it should work under conditions mentioned above, but I'm not
sure. It will be better if you specify if you install grub in mbr or in s=
ome
partition (like hda1), and how it does not work. The text that it writes
on screen is useful to know if some part of grub was loaded, or your prob=
lem
is 'generic' (i.e. any boot loader will fail this way...).

Anyway, I'm responding to this, because I don't know where is the right
place for this question. This (development list of grub2) is not.

> is it possible to clone an entire HD to another one (with exactly the
> same space/sectors/heads etc) without reinstalling grub ?
>
> I'm doing:
>
>         dd if=3D/dev/hda of=3D/dev/hdb
>
>         dd if=3D/dev/hda of=3Dhda.mbr bs=3D512 count=3D1
>
>         sfdisk -d /dev/hda > hda.sf
>
> to clone the HD, save the MBR and partition table, and then:
>
>         dd if=3Dhda.mbr of=3D/dev/hdb
>
>         sfdisk /dev/hdb < hda.sf
>
> to restore the MBR and partition table on the target drive.
>
> As this seems not to work (at least on i386), do I need to backup
> something else ? Of course, the original HD start with a perfectly
> working grub.
>
> thanks in advance,
>
>       Giampaolo


--=20
                                            Tomas 'Ebi' Ebenlendr
                                            http://get.to/ebik



