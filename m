Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JsKxT-00054D-Gn
	for mharc-grub-devel@gnu.org; Sat, 03 May 2008 12:51:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JsKxR-00053k-LR
	for grub-devel@gnu.org; Sat, 03 May 2008 12:51:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JsKxP-000526-59
	for grub-devel@gnu.org; Sat, 03 May 2008 12:51:33 -0400
Received: from [199.232.76.173] (port=51323 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JsKxP-00051z-1j
	for grub-devel@gnu.org; Sat, 03 May 2008 12:51:31 -0400
Received: from mx.gbnetc.it ([62.123.21.220] helo=firemaiden.gbnetc.it)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <vega+grub@gbnetc.it>) id 1JsKxO-0001di-Ln
	for grub-devel@gnu.org; Sat, 03 May 2008 12:51:31 -0400
Received: from localhost (localhost [127.0.0.1])
	by firemaiden.gbnetc.it (Postfix) with ESMTP id 13FDF9049F2
	for <grub-devel@gnu.org>; Sat,  3 May 2008 19:01:13 +0200 (CEST)
X-Virus-Scanned: amavisd-new at gbnetc.it
Received: from firemaiden.gbnetc.it ([127.0.0.1])
	by localhost (firemaiden.gbnetc.it [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id X8dfYUvsEudX for <grub-devel@gnu.org>;
	Sat,  3 May 2008 19:01:05 +0200 (CEST)
Received: from posta.micomnet.it (unknown [62.123.21.221])
	by firemaiden.gbnetc.it (Postfix) with ESMTP id 3C5C7931FE8
	for <grub-devel@gnu.org>; Sat,  3 May 2008 19:01:05 +0200 (CEST)
MIME-Version: 1.0
Date: Sat, 03 May 2008 18:54:11 +0200
From: Marco "Vega" Trucillo <vega+grub@gbnetc.it>
To: grub-devel@gnu.org
Message-ID: <07ec306a05bba69def5dfe841f998b94@62.123.21.220>
X-Sender: vega+grub@gbnetc.it
User-Agent: RoundCube Webmail/0.1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: chainloader problem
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
X-List-Received-Date: Sat, 03 May 2008 16:51:34 -0000

Hi to all,  =20

I'm marco and I'm new to grub-devel maling list. Forgive me for my bad
English. I have a strange issue with chainloader both with 1.96 and last
csv version.
I've compiled grub2 and I installed it on a usb stick with

dd if=3Dboot.img of=3D/dev/sdc=20
dd if=3Dmycore.img of=3D/dev/sdc seek=3D1

It boot and I got grub shell's prompt. From here I'm able to boot linux o=
n
my primary harddisk that biosdisk driver see as (hd1). The usbstick is
(hd0).
But if I try to boot my first hard disk or windows with
chainloader (hd1)+1
boot

or for windows
chainloader (hd1,1)+1
boot

the screen became black and it hang...

but If I try to load the same grub2 image with grub-0.96 it work! i.e.: I
start with grub-0.96 cd... Now primary disk is (hd0) and usbpen is (hd1)
from grub-0.96 shell I run
kernel (hd1)1+125   <-this because my grub-1.96 core image is 125 blocks
boot

I got grub-1.96 shell... then=20
chainloader (hd0)+1
boot
and my first disk start....

Have you some idea about this strange issues ?
=20

Thanks in advance and forgive me again for my bat english
=20



