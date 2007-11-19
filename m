Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IuBSa-0003sw-5z
	for mharc-grub-devel@gnu.org; Mon, 19 Nov 2007 13:35:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IuBSY-0003q1-0k
	for grub-devel@gnu.org; Mon, 19 Nov 2007 13:35:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IuBSX-0003oc-1u
	for grub-devel@gnu.org; Mon, 19 Nov 2007 13:35:01 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IuBSW-0003oS-CG
	for grub-devel@gnu.org; Mon, 19 Nov 2007 13:35:00 -0500
Received: from mtiwmhc11.worldnet.att.net ([204.127.131.115])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hansolofalcon@worldnet.att.net>) id 1IuBSW-0002lx-21
	for grub-devel@gnu.org; Mon, 19 Nov 2007 13:35:00 -0500
Received: from who8 (h-69-3-194-141.nycmny83.dynamic.covad.net[69.3.194.141])
	by worldnet.att.net (mtiwmhc11) with SMTP
	id <2007111918345811100hat67e>; Mon, 19 Nov 2007 18:34:58 +0000
From: "Gregg C Levine" <hansolofalcon@worldnet.att.net>
To: "'The development of GRUB 2'" <grub-devel@gnu.org>
Date: Mon, 19 Nov 2007 13:35:02 -0500
Message-ID: <00be01c82ada$e71c5550$6401a8c0@who8>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook, Build 10.0.6822
In-Reply-To: <17a7940a0711190843p61254863xb7a8102b5698418c@mail.gmail.com>
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.3198
Importance: Normal
Thread-Index: Acgqy07e3iObKaf8Tqy/elTn1yUHAwADjCFg
X-detected-kernel: by monty-python.gnu.org: NetCache Data OnTap 5.x
Subject: RE: Help in grub config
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
X-List-Received-Date: Mon, 19 Nov 2007 18:35:02 -0000

Hello!
Are you aware, sir, that the grub configuration you've posted is more =
for
the original one? This is what we are currently calling Grub-Legacy. It =
is
supported, more discussed, then really supported, on the originally =
titled
list bug-grub also found where you've found us.

Can you obviously confirm more for my needs, then the rest of the team, =
that
you are actually thinking of Grub2 here?

Incidentally, the use of a splash image also confirms that you're using =
a
localized release of the boot loader. Splash images are discouraged =
under
normal considerations.=20
--
Gregg C Levine hansolofalcon@worldnet.att.net
"The Force will be with you always." Obi-Wan Kenobi
=A0=20


> -----Original Message-----
> From: grub-devel-bounces+hansolofalcon=3Dworldnet.att.net@gnu.org
[mailto:grub-devel-
> bounces+hansolofalcon=3Dworldnet.att.net@gnu.org] On Behalf Of Jo=E3o
Guilherme Sauer
> Sent: Monday, November 19, 2007 11:43 AM
> To: grub-devel@gnu.org
> Subject: Help in grub config
>=20
> Hi Guys,
>=20
> I would like to changemy grub to enter only when I press the F12
> button. If this key is not pressed, the grub will enter in the linux.
> So, here is my menu.lst:
> **************************************************
> default=3D0
> timeout=3D5
> splashimage=3D(hd0,2)/boot/grub/splash.xpm.gz
>=20
> title Red Hat Linux
>         root (hd0,2)
>         kernel /boot/vmlinuz-2.4.20-8sysemu ro root=3DLABEL=3D/ =
hdc=3Dide-scsi
>         initrd /boot/initrd-2.4.20-8.img
>=20
> title Windows XP
>         root (hd0,0)
>         chainloader +1
>         makeactive
>  **************************************************
> So, explain again:
> 1- If I don't press F12 key, I would like that the grub select the
default;
> 2- If I press F12 key, I would like that the grub select the other =
option.
>=20
> I know that is possible to assign the F12 to enter command, but by
> this way, I will go enter in the default option and not in the other
> option.
>=20
> How I can do this?
>=20
> thanks a lot,
> Jo=E3o
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



