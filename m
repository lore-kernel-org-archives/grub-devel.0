Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1H4zWm-00053X-4I
	for mharc-grub-devel@gnu.org; Thu, 11 Jan 2007 07:59:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1H4zWk-00051D-Dq
	for grub-devel@gnu.org; Thu, 11 Jan 2007 07:59:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1H4zWi-0004xr-AT
	for grub-devel@gnu.org; Thu, 11 Jan 2007 07:59:29 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1H4zWi-0004xZ-75
	for grub-devel@gnu.org; Thu, 11 Jan 2007 07:59:28 -0500
Received: from [212.71.128.78] (helo=drak.ucw.cz)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1H4zWh-0006i0-7k
	for grub-devel@gnu.org; Thu, 11 Jan 2007 07:59:27 -0500
Received: from drak.ucw.cz (localhost [127.0.0.1])
	by drak.ucw.cz (Postfix) with ESMTP id 025B130
	for <grub-devel@gnu.org>; Thu, 11 Jan 2007 13:59:22 +0100 (CET)
Received: from 195.113.21.135 (SquirrelMail authenticated user ebik)
	by drak.ucw.cz with HTTP; Thu, 11 Jan 2007 13:59:22 +0100 (CET)
Message-ID: <55853.195.113.21.135.1168520362.squirrel@drak.ucw.cz>
In-Reply-To: <45A4CAF8.6040107@stewart.gen.nz>
References: <45A4CAF8.6040107@stewart.gen.nz>
Date: Thu, 11 Jan 2007 13:59:22 +0100 (CET)
From: =?iso-8859-2?Q?Tom=E1=B9_Ebenlendr?= <ebik@drak.ucw.cz>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.5.1
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-2
Content-Transfer-Encoding: quoted-printable
Subject: Re: Grub2 and two Sil3114 chipset cards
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
X-List-Received-Date: Thu, 11 Jan 2007 12:59:30 -0000


Dne 10 Leden 2007, 12:16, Kevin Stewart napsal(a):
> I have an intel system with running debian.
>
>
> I have installed the system with grub2 all was working fine then I cam
> up with the smart idea to add more storage 5 SATA disks planning to
> software raid 5 them
>
> with 1 ST Lab A-223, 4 port SATA card the system boots no problem with =
2
> SATA cards installed 4 drives all on one of the cards the other
> card empty the system still boots, it does not matter which card I have=
 the
> drives on the drives seem to respond correctly if I run the drives spli=
t
> over the cards the system boots to the grub menu then tries to load the
> kernel and fails to a screen like below
>

If I remember correctly, I had old ATA-66 driver, which installed add-on
to bios for booting only if it had hard-drive attached. So with drives
on one card, only one card installs bios add-on. When there are drives
on both cards, both cards installs add-on to bios. This may cause the
problem - the bios of one card somehow overwrites part of bios of the
other card, resulting in badly working bios routine handling the access t=
o
the disk.

If you can somehow configure one of the cards, to not add disks
to bios, then it may work. But my old ATA-66 card had not such option.

The wierd thing is, that grub finds its own files and can read them
(I mean menu.cfg and modules), while it cannot load the linux image
(correct me here if I'm not right). I do not understand this behaviour.

--
                            Tomas Ebenlendr
                            http://drak.ucw.cz/ebik



