Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CFJn1-0000lf-P9
	for mharc-grub-devel@gnu.org; Wed, 06 Oct 2004 17:57:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CFJn0-0000lU-4X
	for grub-devel@gnu.org; Wed, 06 Oct 2004 17:57:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CFJmz-0000l0-68
	for grub-devel@gnu.org; Wed, 06 Oct 2004 17:57:37 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CFJmz-0000kq-2L
	for grub-devel@gnu.org; Wed, 06 Oct 2004 17:57:37 -0400
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1CFJg3-00033X-Qr
	for grub-devel@gnu.org; Wed, 06 Oct 2004 17:50:28 -0400
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	i96LoPnG001904
	(version=TLSv1/SSLv3 cipher=RC4-MD5 bits=128 verify=NO)
	for <grub-devel@gnu.org>; Wed, 6 Oct 2004 22:50:26 +0100
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
User-Agent: KMail/1.7
References: <200410060329.44046.tim.lists@majoroak.f2s.com>
	<200410061618.45255.tim.lists@majoroak.f2s.com>
	<87brff97lv.fsf@marco.marco-g.com>
In-Reply-To: <87brff97lv.fsf@marco.marco-g.com>
MIME-Version: 1.0
Date: Wed, 6 Oct 2004 22:50:10 +0100
Content-Type: multipart/signed; boundary="nextPart3295128.aAQ03QOP8q";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200410062250.23986.tim.lists@majoroak.f2s.com>
Subject: Re: [patch] Widening terminal coordinates,
	and reading terminal size.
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
X-List-Received-Date: Wed, 06 Oct 2004 21:57:38 -0000

--nextPart3295128.aAQ03QOP8q
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Wednesday 06 Oct 2004 16:41, Marco Gerards wrote:

> How about getdimensions?  That is the term that is used in the Hurd.
Perfect.

>
> > Would it be better for grub_getxy and grub_getsizexy (or whatever it is
> > called) to handle the case of null pointers, rather than the terminal
> > drivers?
>
> The case of null pointers?  I think when you have a nullpointer this
> is a bug, no?

As it stands, when a result is not wanted, a null pointer may be passed and=
=20
will not be dereferneced. In light of you comments the feture will be=20
removed.

[snip]

> As above is very confusing.  In that case I would do:

I will change it.

=2D-=20
Member AFFS, WYLUG, SWP (UK), ANL, RESPECT, Leeds SA, Leeds Anti-war coalit=
ion
No to software patents!    No to DRM/EUCD - hands off our computers!

--nextPart3295128.aAQ03QOP8q
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.5 (GNU/Linux)

iD8DBQBBZGifjXSPyZ9/z+QRAjIoAKCIGT8v46jAZQ1xIjHVBgIAQxN0WgCgjKXS
YTv1JsYqFXHD8FTVfQFUiTQ=
=U43e
-----END PGP SIGNATURE-----

--nextPart3295128.aAQ03QOP8q--


