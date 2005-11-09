Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EZv7Z-0006FZ-Tm
	for mharc-grub-devel@gnu.org; Wed, 09 Nov 2005 13:56:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EZv7Y-0006FI-LE
	for grub-devel@gnu.org; Wed, 09 Nov 2005 13:56:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EZv7Q-0006D7-KA
	for grub-devel@gnu.org; Wed, 09 Nov 2005 13:56:32 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EZv7Q-0006Cz-GI
	for grub-devel@gnu.org; Wed, 09 Nov 2005 13:56:24 -0500
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EZv7P-0003XM-Bn
	for grub-devel@gnu.org; Wed, 09 Nov 2005 13:56:24 -0500
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	jA9Iu9ci012002
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Wed, 9 Nov 2005 18:56:12 GMT
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.54)
	id 1EZv7A-0001if-Dn
	for grub-devel@gnu.org; Wed, 09 Nov 2005 18:56:08 +0000
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Wed, 09 Nov 2005 18:56:08 +0000 (GMT)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 9 Nov 2005 18:55:53 +0000
User-Agent: KMail/1.8.2
References: <87wtjibufi.fsf@student.han.nl>
In-Reply-To: <87wtjibufi.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1665728.2XAvTQBPHp";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200511091856.05785.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Subject: Re: Generating init and fini functions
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
X-List-Received-Date: Wed, 09 Nov 2005 18:56:33 -0000

--nextPart1665728.2XAvTQBPHp
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Tuesday 08 Nov 2005 23:18, Marco Gerards wrote:

> -  grub_configfile_init ();
> -  grub_search_init ();
> -  grub_test_init ();
> -
> +
> +  grub_init_all ();
> +
>    /* XXX: Should normal mode be started by default?  */
>    grub_normal_init ();

That call should go as well.


=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart1665728.2XAvTQBPHp
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQBDckZFjXSPyZ9/z+QRAqh6AKC3BWxrcOEuQvkcCoR80sYxVhH9hACg4RdU
2DCG12kJIySlNEfwWOEQT8A=
=hakA
-----END PGP SIGNATURE-----

--nextPart1665728.2XAvTQBPHp--


