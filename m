Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CJKJ9-0005vs-UN
	for mharc-grub-devel@gnu.org; Sun, 17 Oct 2004 19:19:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CJKJ7-0005vf-Mi
	for grub-devel@gnu.org; Sun, 17 Oct 2004 19:19:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CJKJ6-0005vT-Kq
	for grub-devel@gnu.org; Sun, 17 Oct 2004 19:19:20 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CJKJ6-0005vQ-8X
	for grub-devel@gnu.org; Sun, 17 Oct 2004 19:19:20 -0400
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1CJKBf-0007Yu-P5
	for grub-devel@gnu.org; Sun, 17 Oct 2004 19:11:40 -0400
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	i9HNBbnG014064
	(version=TLSv1/SSLv3 cipher=RC4-SHA bits=128 verify=NO)
	for <grub-devel@gnu.org>; Mon, 18 Oct 2004 00:11:37 +0100
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.34)
	id 1CJKBc-0003xo-KF
	for grub-devel@gnu.org; Mon, 18 Oct 2004 00:11:36 +0100
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Mon, 18 Oct 2004 00:11:35 +0100 (BST)
To: grub-devel@gnu.org
Date: Mon, 18 Oct 2004 00:11:03 +0100
User-Agent: KMail/1.7
References: <200410091742.27861.T.E.Baldwin99@members.leeds.ac.uk>
	<87655djzxj.fsf@marco.marco-g.com>
In-Reply-To: <87655djzxj.fsf@marco.marco-g.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart3933086.sl9s5zxBzm";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200410180011.22748.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Sender: Timothy Baldwin <tim@majoroak.f2s.com>
Subject: Re: [patch] Dynamic Loader Bugs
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
X-List-Received-Date: Sun, 17 Oct 2004 23:19:22 -0000

--nextPart3933086.sl9s5zxBzm
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

I've just come back from the European Social Forum - been staying at the=20
Millennium Dome.

On Thursday 14 Oct 2004 12:34, Marco Gerards wrote:
> Timothy Baldwin <tim.lists@majoroak.f2s.com> writes:
> > 1. Gcc 3.4 will delete the module initialization and finalisation
> > functions as they appear to be unused.
>
> Why do you use the used attribute here?  Isn't that what is default?

The used attribute is neither the default or the opposite of the unused=20
attribute, it tells gcc that a static function is used despite not being=20
referred to in the same source file (after preprocessing). I refer you to t=
he=20
gcc documentation.

> Can you fix bug #4 as well?

Can do, now that I have read some ELF docs.

> Can you please use "diff -up" next time when making a patch?  That
> makes it easier to read.

Will do.


=2D-=20
Member AFFS, WYLUG, SWP (UK), ANL, RESPECT, Leeds SA, Leeds Anti-war coalit=
ion
No to software patents!    Victory to the Iraqi resistance!

--nextPart3933086.sl9s5zxBzm
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.5 (GNU/Linux)

iD8DBQBBcvwajXSPyZ9/z+QRArEyAJ9sFwQuHI0EU2MYmnfClpZ3jgr4CwCfVYt4
Uvt4WjESwn+OpyOWP57gdk4=
=2HHj
-----END PGP SIGNATURE-----

--nextPart3933086.sl9s5zxBzm--


