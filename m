Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VtaJa-0002zv-L8
	for mharc-grub-devel@gnu.org; Thu, 19 Dec 2013 04:54:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51862)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VtaJT-0002zO-O9
	for grub-devel@gnu.org; Thu, 19 Dec 2013 04:54:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VtaJN-0005YV-U1
	for grub-devel@gnu.org; Thu, 19 Dec 2013 04:54:39 -0500
Received: from mail-ee0-f47.google.com ([74.125.83.47]:40966)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VtaJN-0005YM-NF
	for grub-devel@gnu.org; Thu, 19 Dec 2013 04:54:33 -0500
Received: by mail-ee0-f47.google.com with SMTP id e51so293261eek.34
	for <grub-devel@gnu.org>; Thu, 19 Dec 2013 01:53:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=RhIUYJF84FicRnn/XvizUzt7O4LIZBHuBY0nUSvy/es=;
	b=sVYQgjxfmrDFDsd5+GXYpzAmNFnmYeJAqn9mLzM0lhVtkvIuqzRGQD4to6oTDqhED0
	EsJaZRwgDoXlu9GrYsuAQLM3SMYm1vx4CrbTQbbJYpmJHK1o9mJmsHjR9SNbyHEhbm4Z
	F/CGnOEwDQAzDiYctpoyZLslWamDNI6+lDGaxC48Kbhnczwarg2TBIupWBnsXdn0+KqE
	kJzdvu1isdkB1JLlvb0Bh/qMtq0/p2q68O07odh3DjiHPuevJ0mVfeMR6lpiriXhmnH1
	qZnXqNBSYLo7Nnrcw/OI9BuBXf1b2V3Hwoq2NrUxE1PvE6lONITZeo8roDou1ZGPvKdv
	WE0w==
X-Received: by 10.15.22.137 with SMTP id f9mr915755eeu.30.1387446837798;
	Thu, 19 Dec 2013 01:53:57 -0800 (PST)
Received: from [10.2.56.203] (public-docking-pat-hg-mapped-0018.ethz.ch.
	[195.176.110.83])
	by mx.google.com with ESMTPSA id l4sm7852009een.13.2013.12.19.01.53.56
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 19 Dec 2013 01:53:56 -0800 (PST)
Message-ID: <52B2C232.70503@gmail.com>
Date: Thu, 19 Dec 2013 10:53:54 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: ext4 inline data (Re: grub-2.02~beta1 happened)
References: <52B2513C.7070104@gmail.com>
	<CAA91j0VJJ5QV957zFMe2CQk8i4Pijeo4+XzD6Ndn-K1iNvxs6w@mail.gmail.com>
In-Reply-To: <CAA91j0VJJ5QV957zFMe2CQk8i4Pijeo4+XzD6Ndn-K1iNvxs6w@mail.gmail.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="a1N5huAcPRbmEvi2kQtdkh10R4peMeRW4"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.83.47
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
X-List-Received-Date: Thu, 19 Dec 2013 09:54:45 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--a1N5huAcPRbmEvi2kQtdkh10R4peMeRW4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 19.12.2013 07:38, Andrey Borzenkov wrote:
> On Thu, Dec 19, 2013 at 5:51 AM, Vladimir '=CF=86-coder/phcoder' Serbin=
enko
> <phcoder@gmail.com> wrote:
>> Hello, all. I've just uploaded 2.02~beta1. This also means that we're
>> now in freeze. I'm willing to consider exceptions on case-by-case basi=
s
>> but it would be exceptions.
>=20
> You did not answer my question whether I should commit ext4 inline
> data support. Do I understand it correctly you do not plan to include
> it in release?
>=20
There were several problems with it:
- Apparently the format isn't completely stable. A discussion dated of
December 2013 proposes to change format in order to squeeze in a little
bit more data.
- Patch would crash on ARM due to misaligned access
- There are memory leaks.
For 2nd and 3rd I've uploaded fixes to andrey/ext4_inline_data but then
because lack of support in version packaged by Debian sid I couldn't
test it.
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--a1N5huAcPRbmEvi2kQtdkh10R4peMeRW4
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKywjIACgkQmBXlbbo5nOsqgwD8DlJ7bv91xpPGUPo8S+2aVt0g
Pk6rB8zakKMUsbsA0pUA/iGqpa9OQAOHiA+AsCUDvgfk6aL0AxGKxKWbJ8Me/inK
=ym0E
-----END PGP SIGNATURE-----

--a1N5huAcPRbmEvi2kQtdkh10R4peMeRW4--

