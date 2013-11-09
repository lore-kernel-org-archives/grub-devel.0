Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VfAbr-0002Vz-2O
	for mharc-grub-devel@gnu.org; Sat, 09 Nov 2013 10:38:03 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53926)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VfAbl-0002Vf-AE
	for grub-devel@gnu.org; Sat, 09 Nov 2013 10:38:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VfAbg-0007ve-BG
	for grub-devel@gnu.org; Sat, 09 Nov 2013 10:37:57 -0500
Received: from mail-ea0-x231.google.com ([2a00:1450:4013:c01::231]:56762)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VfAbg-0007vS-3r
	for grub-devel@gnu.org; Sat, 09 Nov 2013 10:37:52 -0500
Received: by mail-ea0-f177.google.com with SMTP id f15so1739243eak.36
	for <grub-devel@gnu.org>; Sat, 09 Nov 2013 07:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=jnFr9pUvxxiAQhfwkpC5WhJhSpnXzOZ/uZozu7QLcbQ=;
	b=fpnSh3AvLZ3ZblEGnMh7q+pFZLJ1bgyJCqlVqaAdZ8o/oYAgXqwwHw+uuqlId1bGja
	NZ6pTRRbw6G/Qiy0GhyqbYvSv9wkGlqP+pp8LEZv8+KYCJhZIZbimNnPnVssNQCnMDzH
	mN6kiyQtkh2APYI7GWK4WMm5On3jf8R3CWoJ45jWY/f9flC6kvi1VY7q2XCvu2gE3bt+
	poTcv2K57THf79yVyWkLf48p3F5xjhLBxKHRhtjIUq0G0RAKtRjOBqBKXB+lw08M70Z5
	kAyWSfhAZeUgwFaK6lHIPkjhNZTTn8HS8dPYN+WVrwM5jBUYBad3Ql8MjvB7n+/TgDZI
	CbzQ==
X-Received: by 10.15.50.68 with SMTP id k44mr3894922eew.54.1384011471258;
	Sat, 09 Nov 2013 07:37:51 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id w6sm37345431eeo.12.2013.11.09.07.37.50
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 09 Nov 2013 07:37:50 -0800 (PST)
Message-ID: <527E56CC.5070702@gmail.com>
Date: Sat, 09 Nov 2013 16:37:48 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub2 boot root-on-zfs errors
References: <CAPSTskv1k5OUY3kAP4afLk6srz6p4EayPhbb_n_JrxaTUrv_Sg@mail.gmail.com>
	<CAPSTskvVoS9h+iD=riJfmOWsZdKw9Y0cx-4UO4ubKKy=X0a4mg@mail.gmail.com>
	<CAPSTsktsH6STCjmf+ALUZJydk7yhoSMnLjV2A-5tfPwWns5MRg@mail.gmail.com>
	<CAPSTsksNYQqi_ReucG3bV0Us0n8QKtL6HPg4QqrUTNLSK6vKtA@mail.gmail.com>
In-Reply-To: <CAPSTsksNYQqi_ReucG3bV0Us0n8QKtL6HPg4QqrUTNLSK6vKtA@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2EVADUABEISRFULQLQCNL"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::231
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
X-List-Received-Date: Sat, 09 Nov 2013 15:38:02 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2EVADUABEISRFULQLQCNL
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 09.11.2013 16:31, Beeblebrox wrote:
> As of today, Nov/9/13, I have updated the git repo to latest version.
> The error persists:
>=20
> /usr/bin/ld: unrecognised emulation mode: elf_i386
> Supported emulations: elf_x86_64_fbsd elf_i386_fbsd
> cc: error: linker command failed with exit code 1 (use -v to see invoca=
tion)
> gmake[3]: *** [disk.module] Error 1
> gmake[3]: Leaving directory `/asp/git/grub/grub-core'
>=20
>=20
What is the value of your target_os ?
Did you rerun ./autogen.sh?
> On 11/5/13, Beeblebrox <zaphod@berentweb.com> wrote:
>>>> Unrelated. float and double poisoning is OS-independent.
>>
>> Thank you - I really appreciate that information.
>> Is there anything you would like me to do re
>> Supported emulations: elf_x86_64_fbsd elf_i386_fbsd
>> Or will you be pushing a code revision into trunk?
>> Regards.
>>
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2EVADUABEISRFULQLQCNL
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJ+VswACgkQmBXlbbo5nOuedQD9F0q/mGbVVA39he3lK+lH8DF7
uiUnd+kn7xRbtNVuUUIA/3Z3b65D7SBRDhfqubJ5idzOMCnR1ELPpu/JY/klQg7o
=dWoR
-----END PGP SIGNATURE-----

------enig2EVADUABEISRFULQLQCNL--

