Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DuI89-00058I-Qf
	for mharc-grub-devel@gnu.org; Sun, 17 Jul 2005 19:01:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DuI3h-0003i2-D2
	for grub-devel@gnu.org; Sun, 17 Jul 2005 18:56:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DuI3Z-0003eR-Mj
	for grub-devel@gnu.org; Sun, 17 Jul 2005 18:56:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DuI3Z-0003Qw-5T
	for grub-devel@gnu.org; Sun, 17 Jul 2005 18:56:21 -0400
Received: from [205.158.62.67] (helo=webmail-outgoing.us4.outblaze.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DuHot-0003XN-4v
	for grub-devel@gnu.org; Sun, 17 Jul 2005 18:41:11 -0400
Received: from unknown (unknown [192.168.9.180])
	by webmail-outgoing.us4.outblaze.com (Postfix) with QMQP id
	3845A1800207
	for <grub-devel@gnu.org>; Sun, 17 Jul 2005 22:32:04 +0000 (GMT)
X-OB-Received: from unknown (205.158.62.49)
	by wfilter.us4.outblaze.com; 17 Jul 2005 22:32:04 -0000
Received: by ws1-1.us4.outblaze.com (Postfix, from userid 1001)
	id 2E7834BEAD; Sun, 17 Jul 2005 22:32:04 +0000 (GMT)
Content-Transfer-Encoding: 7bit
Content-Type: multipart/alternative; boundary="_----------=_1121639524151470"
MIME-Version: 1.0
Date: Sun, 17 Jul 2005 17:32:04 -0500
Received: from [84.53.202.16] by ws1-1.us4.outblaze.com with http for
	nruslan@mail.com; Sun, 17 Jul 2005 17:32:04 -0500
From: "Ruslan Nikolaev" <nruslan@mail.com>
To: grub-devel@gnu.org
X-Originating-Ip: 84.53.202.16
X-Originating-Server: ws1-1.us4.outblaze.com
Message-Id: <20050717223204.2E7834BEAD@ws1-1.us4.outblaze.com>
Subject: Re: [PATCH] new ELF64 patch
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
X-List-Received-Date: Sun, 17 Jul 2005 23:01:03 -0000

This is a multi-part message in MIME format.

--_----------=_1121639524151470
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="iso-8859-5"

Hi!

I sent new patch for mutiboot:
http://lists.gnu.org/archive/html/grub-devel/2005-07/msg00130.html

 Is it correct now?

By the way... I have seen that grub2 has a 4Gb limit when detecting
memory size and mmap. I think that is not good for both x86 and x86_64.
i686 for example can use 64 Gb of RAM. As for x86_64 it is 2^52 bytes. I
can try to fix this... But I also need an answer about ELF64 multiboot.

Best regards, Ruslan.

--=20
___________________________________________________________
Sign-up for Ads Free at Mail.com
http://promo.mail.com/adsfreejump.htm


--_----------=_1121639524151470
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html; charset="iso-8859-5"

<P>Hi!</P>
<P>I sent new patch for mutiboot: <A href=3D"http://lists.gnu.org/archive/h=
tml/grub-devel/2005-07/msg00130.html">http://lists.gnu.org/archive/html/gru=
b-devel/2005-07/msg00130.html</A></P>
<P>&nbsp;Is it correct now?</P>
<P>By the way... I have seen that grub2 has a 4Gb limit when detecting memo=
ry size and mmap. I think that is not good for both x86 and x86_64. i686 fo=
r example can use 64 Gb of RAM. As for x86_64 it is 2^52 bytes. I can try t=
o fix this... But I also need an answer about ELF64 multiboot.</P>
<P>Best regards, Ruslan.</P>
<P>&nbsp;</P><BR>

--=20
<p>___________________________________________________________<br>Sign-up f=
or Ads Free at Mail.com<br>
<a href=3D"http://mail01.mail.com/scripts/payment/adtracking.cgi?bannercode=
=3Dadsfreejump01" target=3D"_blank">http://www.mail.com/?sr=3Dsignup</a></p>

--_----------=_1121639524151470--



