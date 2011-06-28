Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QbSta-0006yp-S8
	for mharc-grub-devel@gnu.org; Tue, 28 Jun 2011 03:39:42 -0400
Received: from eggs.gnu.org ([140.186.70.92]:40550)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1QbStT-0006yj-CC
	for grub-devel@gnu.org; Tue, 28 Jun 2011 03:39:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1QbStR-00057x-7w
	for grub-devel@gnu.org; Tue, 28 Jun 2011 03:39:35 -0400
Received: from mailto2.verwaltung.uni-muenchen.de ([141.84.149.7]:48566)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1QbStR-00057Z-2g
	for grub-devel@gnu.org; Tue, 28 Jun 2011 03:39:33 -0400
X-IronPort-AV: E=McAfee;i="5400,1158,6390"; a="2074371"
X-IronPort-AV: E=Sophos;i="4.65,436,1304287200"; d="asc'?scan'208";a="2074371"
Received: from ex2.zuv.uni-muenchen.de ([172.23.2.108])
	by smtpout2.verwaltung.uni-muenchen.de with ESMTP;
	28 Jun 2011 09:39:29 +0200
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="----_=_NextPart_001_01CC3566.83AE180C"
X-MimeOLE: Produced By Microsoft Exchange V6.5
Subject: RE: grub-mklayout - different input format?
Date: Tue, 28 Jun 2011 09:39:29 +0200
Message-ID: <239CEBDEE83EB949A48B6DB812AA19F60368300C@ex2.zuv.uni-muenchen.de>
In-Reply-To: <20110613163606.GJ23533@riva.ucam.org>
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
Thread-Topic: grub-mklayout - different input format?
Thread-Index: Acw1ZoNC7uN7YyNJTQ2oGHWZtFWvqA==
From: "Treutwein Bernhard" <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>
To: "Colin Watson" <cjwatson@ubuntu.com>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 141.84.149.7
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Vladimir 'f-coder/phcoder' Serbinenko <phcoder@gmail.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 28 Jun 2011 07:39:41 -0000

This is a multi-part message in MIME format.

------_=_NextPart_001_01CC3566.83AE180C
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Dear Colin,

according to Vladimir "phcoder" mail (see atachment)=20
grub-mklayout understands only the format delivered=20
by ckbcomp and not the general keymaps(5) format.

Please revert the comitted help text bevor somebody else
gets unusable keyboards ...

regards
--
  Bernhard Treutwein
=20

> -----Original Message-----
> From: Colin Watson [mailto:cjwatson@ubuntu.com]=20
> Sent: Monday, June 13, 2011 6:36 PM
> To: The development of GNU GRUB
> Cc: help-grub@gnu.org
> Subject: Re: grub-mklayout - different input format?
>=20
[...]
> >=20
> > Is the format understood by grub-mklayout the keymaps(5) format?
>=20
> Yes, it is.
>=20
[...]
>=20
> I have committed improved text for future versions of the manual page,
> adding the line:
>=20
>   grub-mklayout processes a keyboard layout description in keymaps(5)
>   format into a format that can be used by GRUB's keymap command.
>=20
> --=20
> Colin Watson                                      =20
> [cjwatson@ubuntu.com]
>=20
>=20
>=20

------_=_NextPart_001_01CC3566.83AE180C
Content-Type: message/rfc822
Content-Transfer-Encoding: 7bit

Content-class: urn:content-classes:message
MIME-Version: 1.0
X-MimeOLE: Produced By Microsoft Exchange V6.5
Subject: Re: grub-mklayout - errors & unusable keyboard
Content-Type: multipart/signed;
	protocol="application/pgp-signature";
	micalg=pgp-sha512;
	boundary="------------enigACCF96D75477B700818FAAD9"
Date: Mon, 27 Jun 2011 16:43:19 +0200
Message-ID: <4E089707.4090909@gmail.com>
In-Reply-To: <239CEBDEE83EB949A48B6DB812AA19F603682C1F@ex2.zuv.uni-muenchen.de>
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
References: <239CEBDEE83EB949A48B6DB812AA19F603682C1F@ex2.zuv.uni-muenchen.de>
From: "Vladimir 'f-coder/phcoder' Serbinenko" <phcoder@gmail.com>
To: "Treutwein Bernhard" <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>,
	"The development of GRUB 2" <grub-devel@gnu.org>
Reply-To: "The development of GNU GRUB" <grub-devel@gnu.org>

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigACCF96D75477B700818FAAD9
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 27.06.2011 16:16, Treutwein Bernhard wrote:
> Hi Vladimir,
>
>> Filing a bug won't help me get more time to it. It would be much more
>> use if you supply the pairs of symbolic names and codepoints.
> The problem is (currently) that there a *lots* of unknown keys and
> I don't really know to which codepoints and or funtion keys these=20
> belong. See also attached list of error messages and the keymap=20
> which produced these errors. This keymap is fully compliant with=20
> the definition given in keymaps(5).
I'm fine with what grub-mklayout is able to do right now. I'm not
interested in reading through the tons of docs to know what the complete
definition is. If you're bothered by these problems, supply me with
either a patch or a definition which can be relatively easily
transformed into the code. Ideally a table which maps the symbols that
you have to what ckbcomp would have generated, possibly with wildcards.
> The guy who helped me to track down the problem has offered to=20
> write a complete parser, which will produce a table of the=20
> following form
>
> state  keynumber  actioncode
>
>
> where state      reflects the shift/modifier state
>       keynumber  a hex code fo the key in question
>       actioncode a codepoint for printable characters or
>                  symbol name for function keys
>
> this table should be easily parseable for grub-mklayout.
>
This would require almost complete rewrite of grub-mklayout. Again, not
interested in those.
We're in doocracy, best way to get anything done is to do it yourself

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigACCF96D75477B700818FAAD9
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4IlwcACgkQNak7dOguQgkVHwD7BjBHow50PQm/hRWc4pwjUo7R
p7Ji5W2pFxdWk0AuBQcA/0id0B1kyaXxRylpyBF+ZNLH+kyGPXEya0a1qGY4eK/t
=0CVN
-----END PGP SIGNATURE-----

--------------enigACCF96D75477B700818FAAD9--



------_=_NextPart_001_01CC3566.83AE180C--

