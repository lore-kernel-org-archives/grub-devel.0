Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OJeDc-00068d-Eh
	for mharc-grub-devel@gnu.org; Tue, 01 Jun 2010 23:02:12 -0400
Received: from [140.186.70.92] (port=49529 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OJeDZ-00066U-9l
	for grub-devel@gnu.org; Tue, 01 Jun 2010 23:02:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OJeDX-0004to-Uc
	for grub-devel@gnu.org; Tue, 01 Jun 2010 23:02:09 -0400
Received: from mail-ew0-f214.google.com ([209.85.219.214]:51664)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OJeDX-0004td-Om
	for grub-devel@gnu.org; Tue, 01 Jun 2010 23:02:07 -0400
Received: by ewy6 with SMTP id 6so1805805ewy.32
	for <grub-devel@gnu.org>; Tue, 01 Jun 2010 20:02:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=wxP1GjBbXawwy78NgeV2sv2sAJKC4t7f1ochfQ/1384=;
	b=r+4zkciyyx9Xw195lleI1h8oKUuXaEjb3LYVQrhBwgDMh+Qu2uTI5Jwi6sknZooVoj
	CeU/KGCvGdo2EhE1mEv9mfD3sbueaYkccEkHbkuMMYiCGCW/D3S9kcN7fDRn6mHNQzfR
	PEPGnh18DirTT5cnzsb0N/Ve5SVXm4Lcz6dDM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=iuP9arF4km4hG/G/qFVziAm927AvzdK1g+SHtGf+apOlndDYoLl5atHFhATBTy3+Zt
	ifp3H4BV3hd7Ttaekll8ubfHSKC6c4NoJCJB9zlV6+2vnWhNVxL17NJSXm/e2LA7Zbyx
	L2HpGaOTqgQedK6SAjTngm1RQvl5sDq3b1e8o=
Received: by 10.213.32.130 with SMTP id c2mr4276621ebd.71.1275447726555;
	Tue, 01 Jun 2010 20:02:06 -0700 (PDT)
Received: from debian.bg45.phnet (gprs51.swisscom-mobile.ch [193.247.250.51])
	by mx.google.com with ESMTPS id 15sm4115767ewy.8.2010.06.01.20.02.04
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 01 Jun 2010 20:02:05 -0700 (PDT)
Message-ID: <4C05C9AB.4010209@gmail.com>
Date: Wed, 02 Jun 2010 05:02:03 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100515 Icedove/3.0.4
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <1268605383.2839.26.camel@homenes1>
	<4BB657BB.60801@gmail.com>	<1270669741.2732.129.camel@homenes1>
	<4BBCED68.3080900@gmail.com>	<1270762038.2730.37.camel@homenes1>
	<4BC892C3.3090507@gmail.com>	<1271794445.4221.93.camel@pracovna>	<1274485618.18038.56.camel@pracovna>	<4BF86523.4090509@gmail.com>
	<1274610426.5231.67.camel@pracovna>	<4BF93F58.3080307@gmail.com>
	<1274634978.6742.13.camel@pracovna>	<4BF9839A.2030704@gmail.com>
	<1274813892.18826.36.camel@pracovna>	<1275238274.6704.21.camel@pracovna>
	<4C02E60A.3060407@gmail.com>	<4C03AA29.2020807@gmail.com>
	<1275342853.4170.133.camel@pracovna>	<4C0451C4.90409@gmail.com>
	<1275426853.4968.64.camel@pracovna> <4C05A579.7080106@gmail.com>
In-Reply-To: <4C05A579.7080106@gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig73EEB1C400CDC44946EE1393"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFT] Re: [Patch] [bug #26237] multiple problems with
	usb	devices
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 02 Jun 2010 03:02:10 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig73EEB1C400CDC44946EE1393
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06/02/2010 02:27 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:=

>> very slow on this controller. Unfortunately I currently have no time t=
o
>> discover why - I am expecting some mistake probably in "toggling" and
>> related code in ohci.c.
>>  =20
>>    =20
> >There is probably some new problem in OHCI because some devices are no=
w
> I've managed to recreate it with one of my USB sticks. Investigating.
>  =20
There were few special cases. (Hopefully) fixed and ccomitted into "usb".=


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig73EEB1C400CDC44946EE1393
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkwFyasACgkQNak7dOguQgkyTwD+MBP94VHAypKgu6O4iObKoSlH
y38xocjWQZLWCa3f/xIBAK5tTyMBcRUOZtfyupYfMaiwmISVsj1N/Oes2QRlZ+Wj
=mIgj
-----END PGP SIGNATURE-----

--------------enig73EEB1C400CDC44946EE1393--

