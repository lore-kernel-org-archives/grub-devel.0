Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VlO2a-0008IG-4p
	for mharc-grub-devel@gnu.org; Tue, 26 Nov 2013 14:11:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55908)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VlO2S-0008Gw-5b
	for grub-devel@gnu.org; Tue, 26 Nov 2013 14:11:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VlO2M-000333-Qg
	for grub-devel@gnu.org; Tue, 26 Nov 2013 14:11:12 -0500
Received: from mail-ea0-x236.google.com ([2a00:1450:4013:c01::236]:51658)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VlO2M-00032p-JP
	for grub-devel@gnu.org; Tue, 26 Nov 2013 14:11:06 -0500
Received: by mail-ea0-f182.google.com with SMTP id o10so5342737eaj.41
	for <grub-devel@gnu.org>; Tue, 26 Nov 2013 11:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=59ezWEJthGX3lblOn8xJBVSnRYmcTSF2ddj36zHNkVs=;
	b=c2a5SMeeXDq9zdW6HqOyb0y8yIFfobbDuyZ4REZ1/5wSdlR0BQ3/3RNOjieRME0wV3
	RJkl0MMSXnK1A93tb2LnZ721ObVhdf1kTSfJus2VSo6sEG2+9s5lHHDB8IyPsNTkaKUL
	QRQOP52F4Stc9/s3Exrb7X1ViFygBvdXdEXwGWzNzhqmQMmD14t4rJ3JxP9zh0fKGDs1
	cUm+ekbCRLdUPNlhkuYuXl+6T5WB+pDw3+iVRLJ6GmLDWMSIDMw9iO54f3m85GxNGqE5
	Kafa4wmZx18LKWVagxirhyn93hLpBogZKeTOu/x5NEuqR9821//SBEPug/Ag09vWlQg/
	NJGg==
X-Received: by 10.14.215.70 with SMTP id d46mr232437eep.147.1385493065773;
	Tue, 26 Nov 2013 11:11:05 -0800 (PST)
Received: from [192.168.1.121] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id w6sm11815983eeo.12.2013.11.26.11.11.04
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 26 Nov 2013 11:11:04 -0800 (PST)
Message-ID: <5294F247.6080707@gmail.com>
Date: Tue, 26 Nov 2013 20:11:03 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: 2.02 Release roadmap
References: <52938FB1.3000108@gmail.com>
	<20131126224957.14063c3d@opensuse.site>
In-Reply-To: <20131126224957.14063c3d@opensuse.site>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2IRKJUFNVOFWALOHINBFG"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::236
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
X-List-Received-Date: Tue, 26 Nov 2013 19:11:17 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2IRKJUFNVOFWALOHINBFG
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 26.11.2013 19:49, Andrey Borzenkov wrote:
> =D0=92 Mon, 25 Nov 2013 18:58:09 +0100
> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=
=B8=D1=88=D0=B5=D1=82:
>=20
>> Hello, all. It's time to start gearing towards 2.02 release
>> - 2.01 number will be skipped in order to follow odd/even convention f=
or
>> release/git.
>> On 17th December will be the feature freeze, after it only bugfixes an=
d
>> documentation will be committed.
>> Release will be when we're confifent enough in absence of major bugs.
>> Features I expect to go in before freeze:
>> - Leif Lindholm's arm64 port: it's pretty complete from what I saw.
>> - multiboot2 extension to skip teminating boot services
>> - mac HFS+ install
>> - yeeloong 3A support (almost done)
>> - grub-file
>> - truecrypt
>> - Andrey's inline inode patch
>>
>> In case anyone has unreviewed patches please inform me as soon as
>> possible (mail could have been lost or I might have forgotten some of =
them)
>>
>=20
> What is the state of new-autogen branch? That's something I'd
> definitely welcome as autogen is not present in all distros which makes=

> maintaining patches that touch build system rather unpleasant.
>=20
Please start new threads for such requests
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2IRKJUFNVOFWALOHINBFG
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKU8kcACgkQmBXlbbo5nOv+QgD8Da3fPchD7E6jHO8dL6UPeOM5
3JEK+qiq0kCiE3/qcqQBAJAibPSTxZn53hGw46EKIrsgfloSrLeCcBkA9HUip8B3
=wPO/
-----END PGP SIGNATURE-----

------enig2IRKJUFNVOFWALOHINBFG--

