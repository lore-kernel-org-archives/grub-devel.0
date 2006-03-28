Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FOCNp-00071x-OT
	for mharc-grub-devel@gnu.org; Tue, 28 Mar 2006 06:29:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FOCNo-00071s-J3
	for grub-devel@gnu.org; Tue, 28 Mar 2006 06:29:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FOCNm-00071L-Lu
	for grub-devel@gnu.org; Tue, 28 Mar 2006 06:29:08 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FOCNm-00071C-Jy
	for grub-devel@gnu.org; Tue, 28 Mar 2006 06:29:06 -0500
Received: from [212.71.128.78] (helo=drak.ucw.cz)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FOCPU-0000he-RA
	for grub-devel@gnu.org; Tue, 28 Mar 2006 06:30:53 -0500
Received: from secured.xercom.cz (localhost [127.0.0.1])
	by drak.ucw.cz (Postfix) with ESMTP id 7840D41
	for <grub-devel@gnu.org>; Tue, 28 Mar 2006 13:29:04 +0200 (CEST)
Received: from 195.113.21.150 (SquirrelMail authenticated user ebik)
	by secured.xercom.cz with HTTP;
	Tue, 28 Mar 2006 13:29:04 +0200 (CEST)
Message-ID: <35063.195.113.21.150.1143545344.squirrel@secured.xercom.cz>
In-Reply-To: <4428C79F.6060106@personnelware.com>
References: <44209DCE.4070208@personnelware.com> <87d5gelv81.fsf@xs4all.nl>
	<44289B57.1010906@personnelware.com>
	<4428C79F.6060106@personnelware.com>
Date: Tue, 28 Mar 2006 13:29:04 +0200 (CEST)
From: =?iso-8859-2?Q?Tom=E1=B9_Ebenlendr?= <ebik@drak.ucw.cz>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.4.4
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-2
X-Priority: 3 (Normal)
Importance: Normal
Content-Transfer-Encoding: quoted-printable
Subject: Re: software raid1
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
X-List-Received-Date: Tue, 28 Mar 2006 11:29:08 -0000


> I was wrong.
> md0 is hda1 + hdc1, but even after changing boot/grub/menu.lst and fsta=
b
> entries from hda1 to md0, hda1 still gets mounted on /, but RO and then
> nothing works. when I boot to a live CD, it looks like md0 should go,
> but I am missing somehting.
>
> btw - "I also need a scipt line to change hda1 to md0." is for manu.lst
> and fstab.  suggestions welcome.
>
> I am starting on step 1 once again.
>
> Carl

Hmm, I think that software raid should be setuped before it is used.
If it is so, you need initramdisk. Search for "RAID root", there should b=
e
some howto.

--=20
                                            Tomas 'Ebi' Ebenlendr
                                            http://get.to/ebik



