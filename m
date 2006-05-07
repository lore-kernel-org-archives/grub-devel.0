Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FckYF-0003TW-IB
	for mharc-grub-devel@gnu.org; Sun, 07 May 2006 10:48:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FckYD-0003SO-HM
	for grub-devel@gnu.org; Sun, 07 May 2006 10:48:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FckYB-0003QY-GZ
	for grub-devel@gnu.org; Sun, 07 May 2006 10:48:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FckYB-0003QV-9n
	for grub-devel@gnu.org; Sun, 07 May 2006 10:47:59 -0400
Received: from [212.27.42.28] (helo=smtp2-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FckYo-0007Ky-3g
	for grub-devel@gnu.org; Sun, 07 May 2006 10:48:38 -0400
Received: from [192.168.0.15] (did75-13-82-243-217-90.fbx.proxad.net
	[82.243.217.90])
	by smtp2-g19.free.fr (Postfix) with ESMTP id 355E8730BD
	for <grub-devel@gnu.org>; Sun,  7 May 2006 16:47:56 +0200 (CEST)
Mime-Version: 1.0 (Apple Message framework v749.3)
Content-Transfer-Encoding: quoted-printable
Message-Id: <D1BDE1D7-A15B-460B-9C70-941A5B39914C@laposte.net>
Content-Type: text/plain; charset=ISO-8859-1; delsp=yes; format=flowed
To: The development of GRUB 2 <grub-devel@gnu.org>
From: =?ISO-8859-1?Q?=C9tienne_Bersac?= <bersace03@laposte.net>
Date: Sun, 7 May 2006 16:47:55 +0200
X-Mailer: Apple Mail (2.749.3)
Subject: Grub2 test on iMac G3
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
X-List-Received-Date: Sun, 07 May 2006 14:48:01 -0000

Hello,

I test the Grub2 on iMac G3, following the howto available at http://=20
grub.enbug.org/TestingOnPowerPC .

Here are some comment i wish useful :

  * even if i set boot-device to hd,2:grubof.modules, i have to =20
manually type "boot" at the OF prompt to have grub loaded. else, the =20
screen keep gray.

  * as grub version is 1.93, i fill grub.cfg with

timeout 5
menuentry "Linux" {
     linux (hd,2)/boot/vmlinux root=3D/dev/hda3
     initrd (hd,2)/boot/initrd.img
}

But then, i have a kernel panic because it do not find root.

I can boot linux with the (great) grub console by typing :

grub> linux (hd,2)/boot/vmlinux root=3D/dev/hda3
grub> initrd (hd,2)/boot/initrd.img
grub> boot

  * The menu does not use the whole screen, only the top left corner. =20=

That's strange.

Wish that helps.

=C9tienne.=


