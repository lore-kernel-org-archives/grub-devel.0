Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RA5nf-0003nN-Vn
	for mharc-grub-devel@gnu.org; Sat, 01 Oct 2011 16:04:43 -0400
Received: from eggs.gnu.org ([140.186.70.92]:36423)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RA5nd-0003mb-DO
	for grub-devel@gnu.org; Sat, 01 Oct 2011 16:04:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RA5nc-0003Dz-4O
	for grub-devel@gnu.org; Sat, 01 Oct 2011 16:04:41 -0400
Received: from mail-ww0-f41.google.com ([74.125.82.41]:45861)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RA5nb-0003Dr-QI
	for grub-devel@gnu.org; Sat, 01 Oct 2011 16:04:40 -0400
Received: by wwf10 with SMTP id 10so2063001wwf.0
	for <grub-devel@gnu.org>; Sat, 01 Oct 2011 13:04:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=DM0AKf1i2eqpmotkltWyfbdTaICJ6ILxAIErIfD9SY8=;
	b=UGzg/kdBNgaxobkepUgp5z0ZFAlO27arZJB9msFeW2v+OMobs9SKgUUMg795st3zJg
	Q50fCVzj0z6QfnQdpQy/6i98SAqSWY+R4IG0ouo06qopeQIguIds9N2Cf27fsAxBSTon
	9f0yTW7/SeFL5VfMyZu78gknUixt7uw+jDxS4=
Received: by 10.227.156.76 with SMTP id v12mr992347wbw.101.1317499478792;
	Sat, 01 Oct 2011 13:04:38 -0700 (PDT)
Received: from debian.x201.phnet (167-164.62-81.cust.bluewin.ch.
	[81.62.164.167])
	by mx.google.com with ESMTPS id s30sm15247479wbm.12.2011.10.01.13.04.36
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 01 Oct 2011 13:04:37 -0700 (PDT)
Message-ID: <4E877253.7060308@gmail.com>
Date: Sat, 01 Oct 2011 22:04:35 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.21) Gecko/20110831 Iceowl/1.0b2 Icedove/3.1.13
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] EHCI driver - USB 2.0 support
References: <1309029199.2532.35.camel@pracovna>	<201106252151.12483.szymon@janc.net.pl>	<1309120668.3268.153.camel@pracovna>
	<4E28A149.4010008@gmail.com>	<1314463338.2555.56.camel@pracovna>
	<4E85E22C.2010804@gmail.com>
	<1317456941.3063.76.camel@pracovna> <4E875653.40902@gmail.com>
In-Reply-To: <4E875653.40902@gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig4D4D556CD31011685ECC07E9"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.41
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
X-List-Received-Date: Sat, 01 Oct 2011 20:04:42 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig4D4D556CD31011685ECC07E9
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01.10.2011 20:05, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> On 01.10.2011 10:15, Ale=C5=A1 Nesrsta wrote:
>> Vladimir '=CF=86-coder/phcoder' Serbinenko p=C3=AD=C5=A1e v P=C3=A1 30=
=2E 09. 2011 v 17:37
>> +0200:
>>> That must be a too long interval of writing e-mail. I started it a mo=
nth
>>> ago, then interrupted and now finishing it
>> No problem, I have often very, very long "response time" too...
>> (sometimes infinite...) :-)
>>
>> According to all comments/changes below - in fact I agree with all, bu=
t
>> I will wait with changes in code until You try EHCI on fuloong or
>> another machine(s), as there could be some additional mistakes/changes=

>> in code after test - or feel totally free to make Your own corrected
>> starting version of this driver code for any experimental branch or
>> trunk.
>>
> Ok, I'll do it since EHCI is important. I also feel like there is no
> need to maroon it in experimental
Pushed corrected version to branches/ehci. Not tested yet.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig4D4D556CD31011685ECC07E9
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk6HclMACgkQNak7dOguQglP6AEAv/T/TmgvPL9D27VhczPnMrF0
2vxxzBbSTmTIQ3jKk4kBALl+lI95oiCRh+jnBnsHYuwDgd0VFW1qSLV/8GeUt9aH
=m9J4
-----END PGP SIGNATURE-----

--------------enig4D4D556CD31011685ECC07E9--

