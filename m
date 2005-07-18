Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DueZn-0003vW-U6
	for mharc-grub-devel@gnu.org; Mon, 18 Jul 2005 18:59:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DueTU-0002ZU-H1
	for grub-devel@gnu.org; Mon, 18 Jul 2005 18:52:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DueTI-0002Tg-Fb
	for grub-devel@gnu.org; Mon, 18 Jul 2005 18:52:26 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DueTG-0002NW-Rl
	for grub-devel@gnu.org; Mon, 18 Jul 2005 18:52:22 -0400
Received: from [205.158.62.67] (helo=webmail-outgoing.us4.outblaze.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DueLt-0005O3-G2
	for grub-devel@gnu.org; Mon, 18 Jul 2005 18:44:45 -0400
Received: from unknown (unknown [192.168.9.180])
	by webmail-outgoing.us4.outblaze.com (Postfix) with QMQP id
	38EF718001B4
	for <grub-devel@gnu.org>; Mon, 18 Jul 2005 22:35:24 +0000 (GMT)
X-OB-Received: from unknown (205.158.62.49)
	by wfilter.us4.outblaze.com; 18 Jul 2005 22:35:24 -0000
Received: by ws1-1.us4.outblaze.com (Postfix, from userid 1001)
	id 314614BEAD; Mon, 18 Jul 2005 22:35:24 +0000 (GMT)
Content-Transfer-Encoding: 7bit
Content-Type: multipart/alternative; boundary="_----------=_1121726124138412"
MIME-Version: 1.0
Date: Mon, 18 Jul 2005 17:35:24 -0500
Received: from [84.53.202.16] by ws1-1.us4.outblaze.com with http for
	nruslan@mail.com; Mon, 18 Jul 2005 17:35:24 -0500
From: "Ruslan Nikolaev" <nruslan@mail.com>
To: grub-devel@gnu.org
X-Originating-Ip: 84.53.202.16
X-Originating-Server: ws1-1.us4.outblaze.com
Message-Id: <20050718223524.314614BEAD@ws1-1.us4.outblaze.com>
Subject: Re: 4Gb memory limit and ELF64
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
X-List-Received-Date: Mon, 18 Jul 2005 22:59:06 -0000

This is a multi-part message in MIME format.

--_----------=_1121726124138412
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="iso-8859-5"

Hi!

When I say about 4Gb limit it means 4Gb limit when GRUB passing memory
information for OS using multiboot specs. I have seen that GRUB doesn't
want to detect more than 4Gb of RAM. In that case OS gets only 4Gb using
multiboot specs. Of course GRUB doesn't need more than 4Gb and it's OK,
but OS can use more than 4Gb of RAM. Isn't it?

... or I'm wrong?

Thank you for your answers :)

2Yoshinori K. Okuji:

ChangeLog:

Added support for X86_64 ELF64:

1. Using ELF64 headers when ELF class is 64-bit.

2. Algorigthm is the same as for ELF32 + several validating:

- separate code for validating ELF64 header

- checking that entry_point is less than 0xffffffff

and so on

3. If ELF class isn't ELF64 then using code for ELF32

That's all.

--=20
___________________________________________________________
Sign-up for Ads Free at Mail.com
http://promo.mail.com/adsfreejump.htm


--_----------=_1121726124138412
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html; charset="iso-8859-5"

<P>Hi!</P>
<P>When I say about 4Gb limit it means 4Gb limit when GRUB passing memory i=
nformation for OS using multiboot specs. I have seen that GRUB doesn't want=
 to detect more than 4Gb of RAM. In&nbsp;that case OS gets only 4Gb using m=
ultiboot specs. Of course GRUB doesn't need more than 4Gb and it's OK, but =
OS can use more than 4Gb of RAM. Isn't it?</P>
<P>... or I'm wrong?</P>
<P>Thank you for your answers :)</P>
<P>&nbsp;</P>
<P>2Yoshinori K. Okuji:</P>
<P>ChangeLog:</P>
<P>Added support for X86_64 ELF64:</P>
<P>1. Using ELF64 headers when&nbsp;ELF class is 64-bit.</P>
<P>2. Algorigthm is the same as for ELF32 + several validating:</P>
<P>- separate code for validating ELF64 header</P>
<P>- checking that entry_point is less than 0xffffffff</P>
<P>and so on</P>
<P>3. If ELF class isn't ELF64 then using code for ELF32</P>
<P>That's all.</P><BR>

--=20
<p>___________________________________________________________<br>Sign-up f=
or Ads Free at Mail.com<br>
<a href=3D"http://mail01.mail.com/scripts/payment/adtracking.cgi?bannercode=
=3Dadsfreejump01" target=3D"_blank">http://www.mail.com/?sr=3Dsignup</a></p>

--_----------=_1121726124138412--



