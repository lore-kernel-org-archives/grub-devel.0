Received: from list by monty-python.gnu.org with archive (Exim 4.34)
	id 1BRlVP-0008QS-8Q
	for mharc-grub-devel@gnu.org; Sun, 23 May 2004 01:26:39 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.34)
	id 1BRlVJ-0008P6-50
	for grub-devel@gnu.org; Sun, 23 May 2004 01:26:33 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.34)
	id 1BRlUg-0008EQ-43
	for grub-devel@gnu.org; Sun, 23 May 2004 01:26:28 -0400
Received: from [212.250.162.6] (helo=dircache04-winn.maildmz.private.ntl.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BRlUe-0008DW-Gb
	for grub-devel@gnu.org; Sun, 23 May 2004 01:25:53 -0400
Received: from bfg.reinhouse.freeserve.co.uk ([217.137.173.112])
	by dircache03-winn.maildmz.private.ntl.com with SMTP id
	<20040521145438.FLQO10774.dircache03-winn.maildmz.private.ntl.com@bfg.reinhouse.freeserve.co.uk>
	for <grub-devel@gnu.org>; Fri, 21 May 2004 15:54:38 +0100
Received: from tim by bfg.reinhouse.freeserve.co.uk with local (Exim 4.32)
	id 1BRBPS-0002zb-EB
	for grub-devel@gnu.org; Fri, 21 May 2004 15:54:06 +0100
From: Timothy Baldwin <T.E.Baldwin99@members.leeds.ac.uk>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 21 May 2004 14:44:47 +0100
User-Agent: KMail/1.6.2
References: <87zna0mxir.fsf@marco.marco-g.com>
In-Reply-To: <87zna0mxir.fsf@marco.marco-g.com>
MIME-Version: 1.0
Message-Id: <200405211444.47965.T.E.Baldwin99@members.leeds.ac.uk>
Content-Type: multipart/signed; protocol="application/pgp-signature";
	micalg=pgp-sha1; boundary="Boundary-02=_PfgrA4FD9p0Hdx9";
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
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
X-List-Received-Date: Sun, 23 May 2004 05:26:36 -0000


--Boundary-02=_PfgrA4FD9p0Hdx9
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



--Boundary-02=_PfgrA4FD9p0Hdx9
Content-Type: application/pgp-signature
Content-Description: signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.4 (GNU/Linux)

iD8DBQBArgfPjXSPyZ9/z+QRAglIAKCkCqChpN6Op2tJkB/J32EB7pe6JwCg11CD
HH6nZQSx2nArCMciZkiwLbw=
=1wZI
-----END PGP SIGNATURE-----

--Boundary-02=_PfgrA4FD9p0Hdx9--


