Received: from list by monty-python.gnu.org with archive (Exim 4.34)
	id 1BRk08-00006x-8m
	for mharc-grub-devel@gnu.org; Sat, 22 May 2004 23:50:16 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.34)
	id 1BRk05-00005t-1p
	for grub-devel@gnu.org; Sat, 22 May 2004 23:50:13 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.34)
	id 1BRjzX-0008QB-Vh
	for grub-devel@gnu.org; Sat, 22 May 2004 23:50:11 -0400
Received: from [199.232.41.8] (helo=mx20.gnu.org)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1BRhPk-00053E-Ej
	for grub-devel@gnu.org; Sat, 22 May 2004 21:04:32 -0400
Received: from [129.11.144.2] (helo=csunb0.leeds.ac.uk)
	by mx20.gnu.org with esmtp (Exim 4.34) id 1BRYc7-0005n3-II
	for grub-devel@gnu.org; Sat, 22 May 2004 11:40:48 -0400
Received: from csunix.leeds.ac.uk (cserv1.leeds.ac.uk [129.11.144.20]) by
	csunb0.leeds.ac.uk (8.9.3/8.6.12) with ESMTP id QAA20340 for
	<grub-devel@gnu.org>; Sat, 22 May 2004 16:22:39 +0100 (BST)
Received: from cslin-gps.csunix.comp.leeds.ac.uk (cslin-gps.csunix.comp
	[129.11.144.9]) by csunix.leeds.ac.uk (8.12.2/) with ESMTP id
	i4MFMdR2026040 for <grub-devel@gnu.org>;
	Sat, 22 May 2004 16:22:39 +0100 (BST)
Received: from localhost (localhost [[UNIX: localhost]])
	by cslin-gps.csunix.comp.leeds.ac.uk (8.12.8/8.11.2) id i4MFMc07032687
	for grub-devel@gnu.org; Sat, 22 May 2004 16:22:38 +0100
From: Timothy Baldwin <timothy.baldwin1@tesco.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 22 May 2004 16:22:34 +0100
User-Agent: KMail/1.6.2
References: <87zna0mxir.fsf@marco.marco-g.com>
In-Reply-To: <87zna0mxir.fsf@marco.marco-g.com>
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature";
	micalg=pgp-sha1; boundary="Boundary-02=_7A3rAt6hrntjcZA";
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Message-Id: <200405221622.35420.timothy.baldwin1@tesco.net>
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
X-List-Received-Date: Sun, 23 May 2004 03:50:13 -0000


--Boundary-02=_7A3rAt6hrntjcZA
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







--Boundary-02=_7A3rAt6hrntjcZA
Content-Type: application/pgp-signature
Content-Description: signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.4 (GNU/Linux)

iD8DBQBAr3A7jXSPyZ9/z+QRAm4dAJ9JZ9wltye7o3m7i+lILN5eyCFNsACfcXZK
7tcxW602wdbE4fRC/mFeXR4=
=xS3w
-----END PGP SIGNATURE-----

--Boundary-02=_7A3rAt6hrntjcZA--


