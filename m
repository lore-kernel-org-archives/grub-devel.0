Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OLysK-0003wn-N2
	for mharc-grub-devel@gnu.org; Tue, 08 Jun 2010 09:29:52 -0400
Received: from [140.186.70.92] (port=38929 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OLysG-0003cO-Gv
	for grub-devel@gnu.org; Tue, 08 Jun 2010 09:29:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OLyoP-0004Fp-1M
	for grub-devel@gnu.org; Tue, 08 Jun 2010 09:25:53 -0400
Received: from fg-out-1718.google.com ([72.14.220.154]:2316)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OLyoO-0004Ff-Pr
	for grub-devel@gnu.org; Tue, 08 Jun 2010 09:25:48 -0400
Received: by fg-out-1718.google.com with SMTP id 16so1607184fgg.12
	for <grub-devel@gnu.org>; Tue, 08 Jun 2010 06:25:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=bfjK2EiXVda7k6ZGSfHlgjhQ344Hzt4CtzwjGMItksA=;
	b=mHPh3qVy4yDx9o0N2vIS6XUjoNfWoydr2F9TEKzNAwkJp0TRUhY1GX0kUSNzlmge01
	QmtuHtyROozUCRAiKP6V0RCiDLz7rBYfG8WDEm0i8BB0cPKl60RpZiOEmTS/KVEA7vpW
	1r0oqC4rpQi83mxaEpJXfFf8MPiUX8jtJ54wk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=Yd2AuAvsxnO5IFSdL4P3SWHqB7K29ZRxPFCcy3K6IsMsK8jU6/deL1qvSCza7Mslrm
	Ne1JyLwb7+0OOMBa3POlMbmH8uNVr1JCpmDYcloMe3QnuO59/TrY/M93pNTVASC2oCk0
	Dv/6NL+SKnPxrvYx8XIvjZVHs9zjwCubDSGlw=
Received: by 10.87.49.36 with SMTP id b36mr11156493fgk.57.1276003547656;
	Tue, 08 Jun 2010 06:25:47 -0700 (PDT)
Received: from debian.bg45.phnet (cx-public-docking-1-145.ethz.ch
	[129.132.149.145])
	by mx.google.com with ESMTPS id e17sm7641528fke.27.2010.06.08.06.25.46
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 08 Jun 2010 06:25:47 -0700 (PDT)
Message-ID: <4C0E44D3.6040908@gmail.com>
Date: Tue, 08 Jun 2010 15:25:39 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100515 Icedove/3.0.4
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <20100518163328.13011.58043.reportbug@localhost>	<20100608094826.GA23950@riva.ucam.org>
	<AANLkTilDzjBc3HYZ-Pv8sSUkamrg6j67GuDkMx9ambyy@mail.gmail.com>
In-Reply-To: <AANLkTilDzjBc3HYZ-Pv8sSUkamrg6j67GuDkMx9ambyy@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigFF13258B33D8AA3C52798CB3"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: 915resolution doesn't work with 945GME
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
X-List-Received-Date: Tue, 08 Jun 2010 13:29:50 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigFF13258B33D8AA3C52798CB3
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06/08/2010 02:39 PM, BVK Chaitanya wrote:
> Where is this 915resolution.c file located exactly?  I can't seem to
> find it in mainline :-(
>  =20
It is in grub-extras. And this list isn't suitable for -extras discussion=

>
>
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigFF13258B33D8AA3C52798CB3
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkwORNoACgkQNak7dOguQglR2wD+No0q/q/L6AGFIPiR61e/2eJF
bVBv920XAkIq1U5nBXAA/R2ituMCWZbfPF/o75RPsLRdzcZ0o+ceyHQsEkQSFolt
=yGtx
-----END PGP SIGNATURE-----

--------------enigFF13258B33D8AA3C52798CB3--

