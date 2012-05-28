Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SZ1hG-0001UV-3O
	for mharc-grub-devel@gnu.org; Mon, 28 May 2012 11:17:26 -0400
Received: from eggs.gnu.org ([208.118.235.92]:52006)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SZ1h7-0001RG-Rj
	for grub-devel@gnu.org; Mon, 28 May 2012 11:17:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SZ1h1-00022Y-Mq
	for grub-devel@gnu.org; Mon, 28 May 2012 11:17:17 -0400
Received: from mail-bk0-f41.google.com ([209.85.214.41]:36767)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SZ1h1-00021v-Bm
	for grub-devel@gnu.org; Mon, 28 May 2012 11:17:11 -0400
Received: by bkcjm19 with SMTP id jm19so2810353bkc.0
	for <grub-devel@gnu.org>; Mon, 28 May 2012 08:17:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=86B0wYUDmHalfj3M8hKc8ecA0laM8nMrD/VFMKOr3dk=;
	b=GcN3PSKnOkhYTApw/wIabKSNhB8oZc0CVOzb6k6IujCdh9Ks//rCHlswxMyWsAFr9Z
	XC+/c5U/yPybldK1PW7d7lnzTpUxb+3enr0s/2CzluzUJ78wbNC7AdZBdD9qxkR8BCpa
	E9hT9b8mSRWBxJbOdQltho74XuZd046oQ/lSU4kxqj1b88cA7OI1qogQL59GYnlfUr2Y
	oJmMbCzhKVSqcmmkT7+f+S2mvV7GKpNyLqAzcz4ZBPYZzYlJq24RyAh3fgf0i9+0cHRf
	UzJXBmc6hEhfcz2uxh1DJfzywGTXVEBMpZw+nSblXk42+njySyOXRRE95XyjmsuSsDSk
	VkJw==
Received: by 10.204.148.83 with SMTP id o19mr3845763bkv.96.1338218228548;
	Mon, 28 May 2012 08:17:08 -0700 (PDT)
Received: from debian.x201.phnet (103-45.203-62.cust.bluewin.ch.
	[62.203.45.103])
	by mx.google.com with ESMTPS id iq16sm14578515bkc.6.2012.05.28.08.17.07
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 28 May 2012 08:17:08 -0700 (PDT)
Message-ID: <4FC396F2.8010407@gmail.com>
Date: Mon, 28 May 2012 17:17:06 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.4) Gecko/20120510 Icedove/10.0.4
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: PXE boot server options patch follow up
References: <201205281041.57924.twhitehead@gmail.com>
In-Reply-To: <201205281041.57924.twhitehead@gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig06B717EA699C526A63DDD103"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.41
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
X-List-Received-Date: Mon, 28 May 2012 15:17:24 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig06B717EA699C526A63DDD103
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 28.05.2012 16:41, Tyson Whitehead wrote:

> Hi All,
>=20
> Back in December I submitted a patch to get grub to also parse the boot=
 server=20
> packet as well for information (in accordance to the PXE spec).
>=20
> http://savannah.gnu.org/bugs/?35193
>=20
> I'm following up here as I can't seem to comment on my own bug report.
>=20
> Is there any reason this patch can't go in?  There hasn't been any reso=
nse to=20
> the bug report.  Some feedback one way or another would be appreciated.=

>=20

Well the patch is for old network support which has been long since
replaced by new one. I recommend using newest version as base for
testing and submitting patches.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig06B717EA699C526A63DDD103
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk/DlvIACgkQNak7dOguQgnO5QD/SKLPPFOZpTSPIbus3puKd0xO
tK8Cy+z7UkRvwHnTl4QA/inaU0vTQ4lf5IlBRpzQ48mbXLaNjU6tb/8J6o1l6iEO
=/i/S
-----END PGP SIGNATURE-----

--------------enig06B717EA699C526A63DDD103--

