Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OMRql-0000Gk-Hq
	for mharc-grub-devel@gnu.org; Wed, 09 Jun 2010 16:26:11 -0400
Received: from [140.186.70.92] (port=36820 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OMRqi-0000B4-N4
	for grub-devel@gnu.org; Wed, 09 Jun 2010 16:26:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OMRqg-0005qy-4f
	for grub-devel@gnu.org; Wed, 09 Jun 2010 16:26:07 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:35573)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OMRqf-0005qe-Sb
	for grub-devel@gnu.org; Wed, 09 Jun 2010 16:26:06 -0400
Received: by bwz1 with SMTP id 1so2026145bwz.0
	for <grub-devel@gnu.org>; Wed, 09 Jun 2010 13:26:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=bNf3mf033j3EDmgBu1rS3wBbO9KxxA4KtAftxSRDyXc=;
	b=R3mKeLoARtmuEDTp3SL+mbI+bCBFPhM0Ht5ci47Nk3w8nvzQ2Xw5yER1qsCjLavUVd
	DagXizCHPT0h9ERLcthnOCA0+sTy0Uplb6JhX19sQFhIP70o6NDMnHUnPdnVE+R8ZXai
	EnSxc+rZIMp2BPsVDHdj1Hrnr755PByEfxQK0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=MYfgUrW3riMxxqVjG1vY6mZvUYuvBwIxhrk6oVCPFH+TrM4cmjC701d6LtkVseQhGR
	9k9VmjEoGKqPSWsdNunzRfx3Ckyyc9Tk9okCYbPIBslmErZOWbpSs0xWQUe6tvABh92N
	f/KdkKREVYMunxuowT8/WcTgRt6UJigM1KcI0=
Received: by 10.204.25.210 with SMTP id a18mr1461348bkc.175.1276115164590;
	Wed, 09 Jun 2010 13:26:04 -0700 (PDT)
Received: from debian.bg45.phnet (gprs41.swisscom-mobile.ch [193.247.250.41])
	by mx.google.com with ESMTPS id
	z20sm31040953bkx.21.2010.06.09.13.26.03
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 09 Jun 2010 13:26:03 -0700 (PDT)
Message-ID: <4C0FF8DA.4020607@gmail.com>
Date: Wed, 09 Jun 2010 22:26:02 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100515 Icedove/3.0.4
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <AANLkTimOJ9HoDUATUt6c4ItqeWqrqOjHxSHLCfjWaLkK@mail.gmail.com>
	<4C0D5600.20003@gmail.com>
	<AANLkTikOF1Y_8-sHNOedc5jgQ_NSjC3F1NTcFaK_u8T9@mail.gmail.com>
In-Reply-To: <AANLkTikOF1Y_8-sHNOedc5jgQ_NSjC3F1NTcFaK_u8T9@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig11BE20147E5244AD9E398A0F"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Vendor power-on button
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
X-List-Received-Date: Wed, 09 Jun 2010 20:26:10 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig11BE20147E5244AD9E398A0F
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06/08/2010 03:41 PM, Henrique Ferreiro wrote:
>> It looks correct. Did you try using GRUB_DEFAULT_BUTTON ?
>>    =20
> Sorry I am not using mainline and I can't do such a change right now.
>
>  =20
Ok. I added this info to the texinfo manual marking it as "non-confirmed"=
=2E
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig11BE20147E5244AD9E398A0F
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkwP+NoACgkQNak7dOguQgnM6QEAkglDB0FQ3isXaXqEHKgppb13
cs9t3NJFbcnIlMRAH+QBAJBsY/tCqZs3qlQ+X6b+KiPpRdwW4PQYUxPalmg6kv+2
=rXkW
-----END PGP SIGNATURE-----

--------------enig11BE20147E5244AD9E398A0F--

