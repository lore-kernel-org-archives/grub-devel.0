Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GM99l-0005a0-It
	for mharc-grub-devel@gnu.org; Sat, 09 Sep 2006 16:10:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GM99j-0005Zc-TP
	for grub-devel@gnu.org; Sat, 09 Sep 2006 16:10:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GM99h-0005Y6-0s
	for grub-devel@gnu.org; Sat, 09 Sep 2006 16:10:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GM99g-0005Xl-Rx
	for grub-devel@gnu.org; Sat, 09 Sep 2006 16:10:20 -0400
Received: from [64.233.166.181] (helo=py-out-1112.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GM9Aa-0001TC-41
	for grub-devel@gnu.org; Sat, 09 Sep 2006 16:11:16 -0400
Received: by py-out-1112.google.com with SMTP id d42so1110044pyd
	for <grub-devel@gnu.org>; Sat, 09 Sep 2006 13:10:20 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:date:from:to:subject:message-id:mime-version:content-type:content-disposition:x-operating-system:user-agent:sender;
	b=ke2TZPKlDfTSnD1uQ5Bkao09deMZIwdHkZMu04zfCy95gkYUDi4uO8Bl4jk+CTM/bOd+Kvqtx82J9IAW9lXCRurgsLsaH0/ytvUfwoeq+uSAogf0bm/4zxyRBeFUqdIwHMbRGolRpX6hHDsVrrpORFUHQix4nMKn5MbI5H6xNr8=
Received: by 10.65.237.19 with SMTP id o19mr3210943qbr;
	Sat, 09 Sep 2006 13:10:19 -0700 (PDT)
Received: from localhost ( [196.202.58.82])
	by mx.gmail.com with ESMTP id f18sm2045957qba.2006.09.09.13.10.15;
	Sat, 09 Sep 2006 13:10:19 -0700 (PDT)
Date: Sat, 9 Sep 2006 23:10:02 +0300
From: Khaled Hosny <khaledhosny@eglug.org>
To: grub-devel@gnu.org
Message-ID: <20060909192239.GC10618@penguin.homenetwork>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="EY/WZ/HvNxOox07X"
Content-Disposition: inline
X-Operating-System: Linux penguin 2.6.17-gentoo-r2
User-Agent: Mutt/1.5.11
Sender: Khaled Hosny <dr.khaled.hosny@gmail.com>
Subject: I need some help with gfxterm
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
X-List-Received-Date: Sat, 09 Sep 2006 20:10:24 -0000


--EY/WZ/HvNxOox07X
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

I was exploring the new video subsystem of GRUB2 (1.94), I followed the
instructions in GRUB wiki about using gfxterm.
This what I did:
	insmod video
	insmod vbe
	insmod font
	font (fd1)/unifont.pff
	insmod gfxterm
	set gfxmode 1024x768x32
	insmod terminal
OK, no errors till now, then:
	terminal gfxterm
here I got that error:
	error: Can't locate valid adapter for mode
and nothing changes.
BTW I'm trying this under qemu.
--=20
Khaled Hosny

Egyptian GNU/Linux user
Member of Arabeyes translation team [www.arabeyes.org]
My Blog: [khalid_hosny.manalaa.net]

--EY/WZ/HvNxOox07X
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.5 (GNU/Linux)

iD8DBQFFAx+aElX4alT4K3ARAo2CAJ9xY1HgvobKXLuAd4X0KIju0vc4qQCfXnCP
sHvvhrL286en9gC9xvTHiMw=
=HyLT
-----END PGP SIGNATURE-----

--EY/WZ/HvNxOox07X--


