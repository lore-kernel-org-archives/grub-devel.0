Received: from list by monty-python.gnu.org with archive (Exim 4.34)
	id 1BRn0y-0002ts-O4
	for mharc-grub-devel@gnu.org; Sun, 23 May 2004 03:03:20 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.34)
	id 1BRkGp-0003VW-WD
	for grub-devel@gnu.org; Sun, 23 May 2004 00:07:32 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.34)
	id 1BRj4D-0005TM-Im
	for grub-devel@gnu.org; Sat, 22 May 2004 22:50:58 -0400
Received: from [199.232.41.8] (helo=mx20.gnu.org)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1BRhMT-0004Yu-5R
	for grub-devel@gnu.org; Sat, 22 May 2004 21:01:09 -0400
Received: from [212.250.162.6] (helo=fep04-winn.maildmz.private.ntl.com)
	by mx20.gnu.org with esmtp (Exim 4.34) id 1BRVxN-0006qm-VH
	for grub-devel@gnu.org; Sat, 22 May 2004 08:50:34 -0400
Received: from bfg.reinhouse.freeserve.co.uk ([217.137.179.35])
	by fep04-winn.maildmz.private.ntl.com with SMTP id
	<20040522124745.EYMK7088.fep04-winn.maildmz.private.ntl.com@bfg.reinhouse.freeserve.co.uk>
	for <grub-devel@gnu.org>; Sat, 22 May 2004 13:47:45 +0100
Received: from tim by bfg.reinhouse.freeserve.co.uk with local (Exim 4.32)
	id 1BRVty-0000hT-6J
	for grub-devel@gnu.org; Sat, 22 May 2004 13:46:58 +0100
From: Timothy Baldwin <timothy.baldwin1@tesco.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 22 May 2004 13:45:06 +0100
User-Agent: KMail/1.6.2
References: <87zna0mxir.fsf@marco.marco-g.com>
In-Reply-To: <87zna0mxir.fsf@marco.marco-g.com>
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature";
	micalg=pgp-sha1; boundary="Boundary-02=_Tt0rAgtxt1/XPoa";
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Message-Id: <200405221345.07359.timothy.baldwin1@tesco.net>
Sender: Timothy Baldwin <tim@reinhouse.freeserve.co.uk>
Subject: Re: PPC Port
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 23 May 2004 07:03:18 -0000


--Boundary-02=_Tt0rAgtxt1/XPoa
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Sunday 28 March 2004 23:12, Marco Gerards wrote:
> Hi,
>
> Some minutes ago I've committed the PPC port of GRUB 2.  It is not
> completely done yet, this mail is to describe some bugs and short
> comings of it.
>

What configuration of gcc and binutils do I need to compile it?=20

> - Johan's ieee1275 functions.

Why is all the ieee1272 code under "powerpc" directories? ieee1272 is not P=
PC=20
specific.


=2D-=20
Member AFFS, WYLUG, SWP (UK), ANL, RESPECT, Leeds SA, Leeds Anti-war coalit=
ion
No to software patents!    No to DRM/EUCD - hands off our computers!





--Boundary-02=_Tt0rAgtxt1/XPoa
Content-Type: application/pgp-signature
Content-Description: signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.4 (GNU/Linux)

iD8DBQBAr0tTjXSPyZ9/z+QRAiPrAKCshQv+SUHC2QQ2iz6HuBKlE245cQCfWv6m
g8Dm+I9CAJCCHkFZs/8XFcY=
=hEAZ
-----END PGP SIGNATURE-----

--Boundary-02=_Tt0rAgtxt1/XPoa--


