Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VerQ0-0001KZ-Ti
	for mharc-grub-devel@gnu.org; Fri, 08 Nov 2013 14:08:32 -0500
Received: from eggs.gnu.org ([208.118.235.92]:38874)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VerMN-0008Iz-Qe
	for grub-devel@gnu.org; Fri, 08 Nov 2013 14:08:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VerEn-0003q1-Qj
	for grub-devel@gnu.org; Fri, 08 Nov 2013 13:58:03 -0500
Received: from mail-ee0-x234.google.com ([2a00:1450:4013:c00::234]:44839)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VerEn-0003pm-JU
	for grub-devel@gnu.org; Fri, 08 Nov 2013 13:56:57 -0500
Received: by mail-ee0-f52.google.com with SMTP id e49so1209754eek.39
	for <grub-devel@gnu.org>; Fri, 08 Nov 2013 10:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=n+cBm3dNgtVrFzKirj+L2jcW6swUj+BE4bM3M1fT9PI=;
	b=UOwe6jStI3CaE0SlzAHQWJEjqLxeZrSdPwyOwM5Uw8ZZddy3E3EaFLB2u7KlQvmTaI
	sLPvLIZ/y4spCSjR0P7Tlrybs/1ZfW+yBFeGZ+Dgk3l6uXx3dbDBOsih4/Ut+iO5Vosj
	RNwpAGS9JJP9KKeskPTYdNUFTAQqzWsTcfrIayCStNJmCdwLxBK2rYUggkKIM+LieSNA
	Q8y5FQRuiKx1T9lt7LEc+Na/3kgSm01dIZvfW39lEHoivBe+URHjNPl12NZ+loZteW+n
	Tc/GucCSvSKbC6CDDmqAtxZgvGCiESS/ZVndeQn2H0HpqWJiEJq2s6Sq2bnsfzKoet9m
	FEAw==
X-Received: by 10.14.180.73 with SMTP id i49mr4599905eem.55.1383937016670;
	Fri, 08 Nov 2013 10:56:56 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id
	u46sm26133845eep.17.2013.11.08.10.56.55 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 08 Nov 2013 10:56:56 -0800 (PST)
Message-ID: <527D33F6.8080707@gmail.com>
Date: Fri, 08 Nov 2013 19:56:54 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: __stack_chk_fail in regexp is not defined
References: <20131108124231.3fa344de@crass-Ideapad-Z570>
In-Reply-To: <20131108124231.3fa344de@crass-Ideapad-Z570>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2WIODCXCBFUGNJMSWFNNR"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::234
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
X-List-Received-Date: Fri, 08 Nov 2013 19:08:31 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2WIODCXCBFUGNJMSWFNNR
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 08.11.2013 19:42, Glenn Washburn wrote:
> Now, I'm getting this error while building.  Bug in the awk script?
>=20
> cat syminfo.lst | sort | gawk -f ./grub.git/grub-core/genmoddep.awk >
> moddep.lst || (rm -f moddep.lst; exit 1) __stack_chk_fail in regexp is
> not defined
>=20
Can you send me in private relocator.module ?
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2WIODCXCBFUGNJMSWFNNR
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJ9M/cACgkQmBXlbbo5nOsNAQD/dvQ44j5mEIe9y4NE24IwQHEF
SI8S51yf51shMCTD1P8BAK2Lc39hg3z+PlBn0D6eDCZYHFoAYA2pLObXbn1qT+Jk
=/C0/
-----END PGP SIGNATURE-----

------enig2WIODCXCBFUGNJMSWFNNR--

