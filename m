Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P1lRr-0004Vx-Lc
	for mharc-grub-devel@gnu.org; Fri, 01 Oct 2010 15:39:15 -0400
Received: from [140.186.70.92] (port=33299 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P1kl1-0002tA-KX
	for grub-devel@gnu.org; Fri, 01 Oct 2010 14:55:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1P1kTw-0007u8-9j
	for grub-devel@gnu.org; Fri, 01 Oct 2010 14:37:25 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:45721)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1P1kTw-0007t2-41
	for grub-devel@gnu.org; Fri, 01 Oct 2010 14:37:20 -0400
Received: by mail-fx0-f41.google.com with SMTP id 10so2951812fxm.0
	for <grub-devel@gnu.org>; Fri, 01 Oct 2010 11:37:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=ay/hYjMQI1FwheF77HDEqxecPJamPRTk/HnIS/MA8Yk=;
	b=Duc3sSQbsiM3hC10oY1huvLdKdY29cUOzWiMyIfzDLFdNrrIteEcD9szrPkpZH4jVT
	76dx47YHgoTRFiNYz55Ufzkc5LnEDgQVV/92doGAuuU4uohwuoEaaX7nLry6XYyvnqr7
	bdzDTwx1BhlieVlPrdvcgG7hNMH44ZlbMesHA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=ZZJQo8vRgdHzbPqesNYVFv2Goai3Bzb2YPpWtjwav0qy2EUlk7WN08vMPnz3/Upx7e
	9TaXfsN5D9J5Rey36CeVQD48mQ0Rf0m6g+hrzcr0Khhn8EMpLut5NJne9gl6ayDVQ0fE
	LCJH51n1zXWPfp85Z2uhV9aKwHRqboxfyzaC4=
Received: by 10.223.108.2 with SMTP id d2mr5825640fap.7.1285958239535;
	Fri, 01 Oct 2010 11:37:19 -0700 (PDT)
Received: from debian.bg45.phnet (156-70.203-62.cust.bluewin.ch
	[62.203.70.156])
	by mx.google.com with ESMTPS id r5sm798369faq.8.2010.10.01.11.37.15
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 01 Oct 2010 11:37:16 -0700 (PDT)
Message-ID: <4CA62A5A.8050105@gmail.com>
Date: Fri, 01 Oct 2010 20:37:14 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <1285944610.6460.3.camel@pracovna>
In-Reply-To: <1285944610.6460.3.camel@pracovna>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigE22F0A957915CF76D3561303"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] scsi.c - cache ID bug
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
X-List-Received-Date: Fri, 01 Oct 2010 19:39:13 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigE22F0A957915CF76D3561303
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 10/01/2010 04:50 PM, Ale=C5=A1 Nesrsta wrote:
> Hi,
>
> I have problem with multi-lun devices in some cases.
>
> I found small bug in "old" problem solution of SCSI cache ID in trunk -=

> see attached patch which should solve it.
>
>  =20
Go ahead
> Regards
> Ales
>
>  =20
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigE22F0A957915CF76D3561303
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkymKloACgkQNak7dOguQgmxwwEAnkMCPsrFc9uZG1I1RMzw/uWN
l+Zq2ovxeNOtHXDG8nMBAL7OAsyQJhHNHUOcpOMsiXpqsGSvS+xtmBQMd2mlCe26
=9NBJ
-----END PGP SIGNATURE-----

--------------enigE22F0A957915CF76D3561303--

