Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VljuJ-0007Xt-SP
	for mharc-grub-devel@gnu.org; Wed, 27 Nov 2013 13:32:15 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51614)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vlju9-0007XW-KG
	for grub-devel@gnu.org; Wed, 27 Nov 2013 13:32:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vlju1-0004BF-7w
	for grub-devel@gnu.org; Wed, 27 Nov 2013 13:32:05 -0500
Received: from mail-ea0-x234.google.com ([2a00:1450:4013:c01::234]:33875)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vlju1-0004BA-1O
	for grub-devel@gnu.org; Wed, 27 Nov 2013 13:31:57 -0500
Received: by mail-ea0-f180.google.com with SMTP id f15so4949538eak.25
	for <grub-devel@gnu.org>; Wed, 27 Nov 2013 10:31:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=87PTaL9vPgnpq+6brrj1CjBtL8vhyI4+8KBen865Jmo=;
	b=TpXACl9lojYBcLgrAL+X9T/ZKzGF99WSLB6CENZ2ekGEp8lA7uXlBbNh0FlsVaN/X4
	oKhWnhjCtQIdwabBNTtn/ySGF4MCNxMX+e8mN3MQ/euBv10n3y7YhwjnMn0gHhiPVqlb
	fmOeONyPdjDEH3W7CjEbwQ4AxZ3kWTM7wl93H2cc+t3QO5BukBZZ8JuIOR6w32ztwjWV
	xnXpIV4fpkjcmtwm5H0NY5BgDeHiHkhjS4/Qc2rlOHI4/Yo7de0J/sS0otjtVwwClnqQ
	wb4cvrUkwKKM+4Obf5nH2YPr1mJckzk6PVoSLMQnlt/m6uTAguB4woUZ1o3x3vSl4k5p
	jEag==
X-Received: by 10.14.109.1 with SMTP id r1mr18056040eeg.32.1385577115996;
	Wed, 27 Nov 2013 10:31:55 -0800 (PST)
Received: from [192.168.1.121] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id
	j46sm22123166eew.18.2013.11.27.10.31.53 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 27 Nov 2013 10:31:53 -0800 (PST)
Message-ID: <52963A9A.70501@gmail.com>
Date: Wed, 27 Nov 2013 19:31:54 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Loading OS/X 10.7 by grub x86_64-efi fails
References: <20130509223205.2ce91646@opensuse.site>
	<518CE5A2.3060500@gmail.com>
	<20131127222630.404b1ca2@opensuse.site>
In-Reply-To: <20131127222630.404b1ca2@opensuse.site>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2KKWXVNVNUSQFALMKWKAF"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::234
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
X-List-Received-Date: Wed, 27 Nov 2013 18:32:14 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2KKWXVNVNUSQFALMKWKAF
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 27.11.2013 19:26, Andrey Borzenkov wrote:
> =D0=92 Fri, 10 May 2013 14:18:42 +0200
> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=
=B8=D1=88=D0=B5=D1=82:
>=20
>> On 09.05.2013 20:32, Andrey Borzenkov wrote:
>>
>>> I have MacBook (Pro?) 3.1 with OS/X 10.7. I installed as second OS
>>> openSUSE 12.3 using EFI CD boot (worked just fine) and x86_64-efi
>>> grub2. I had to manually bless grub on EFI partition to actually boot=

>>> it. os-prober also found installed OS/X and added to boot menu.
>>>
>>> The problem is, both 32 and 64 menu options crash during boot. Is it
>>> supposed to work in the first place? If yes, which diagnostic I can
>>> collect to debug it further?
>>
>> I suppose that the bootargs structure may have changed. I'll look into=

>> it, thank you for reporting.
>>
>=20
> Any progress on it?
What is the exact panic message?



------enig2KKWXVNVNUSQFALMKWKAF
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKWOpoACgkQmBXlbbo5nOuTxwEAjm561p21nEPewvdKWHsq5AsC
QOofP80wE4y34cJrjNUA/00VaCU2zTiCqOxXnRA69dufbboRLOsR+ARQaGLhov7a
=H74g
-----END PGP SIGNATURE-----

------enig2KKWXVNVNUSQFALMKWKAF--

