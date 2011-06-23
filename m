Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QZm5I-0003Eq-WC
	for mharc-grub-devel@gnu.org; Thu, 23 Jun 2011 11:44:49 -0400
Received: from eggs.gnu.org ([140.186.70.92]:39536)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QZm5F-0003Dv-Uv
	for grub-devel@gnu.org; Thu, 23 Jun 2011 11:44:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QZm5D-0001bL-BE
	for grub-devel@gnu.org; Thu, 23 Jun 2011 11:44:45 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:50645)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QZm5C-0001b9-V8
	for grub-devel@gnu.org; Thu, 23 Jun 2011 11:44:43 -0400
Received: by wwf22 with SMTP id 22so1650986wwf.30
	for <grub-devel@gnu.org>; Thu, 23 Jun 2011 08:44:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=Gr1Ynj8H3zzXlSfbD3iOWIGS5KzdbV4NaP+UIolz4+4=;
	b=EEOvuHRIDNnh12mUz/EEdDrl7go9rD7GswvFaP3lJXJoIki6+UODmL/9CNanEIsFNZ
	B3UhZr3hCWFETMG/tTo8eN7E+3j1P5/53NY1lNFBwl2VlTryIUlDEnoTC/gaieEdEgVW
	fl+XP9lmsEYVBcdEmugbcC4mLjkvQ/BjHuFmQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=mAqQbR4NqLfMDWe+2wEyG4vBqYudv0Rz6Ywx8cXfEqLdfkaFimUkImtFhlu8bj0q5Q
	WQgyvEW0r5tXBuKpATBGmqFFOabhfJP3XIR0fsVSklEIRdg17rnbnbfWCNbk3qzf0h8G
	DeSfQzMrgpYvXhtl8haeK/3H+fyJU8JyF7UUc=
Received: by 10.216.82.205 with SMTP id o55mr3258468wee.64.1308843881019;
	Thu, 23 Jun 2011 08:44:41 -0700 (PDT)
Received: from debian.x201.phnet (183-81.62-81.cust.bluewin.ch [81.62.81.183])
	by mx.google.com with ESMTPS id z66sm929014weq.24.2011.06.23.08.44.38
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 23 Jun 2011 08:44:39 -0700 (PDT)
Message-ID: <4E035F65.9030309@gmail.com>
Date: Thu, 23 Jun 2011 17:44:37 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.17) Gecko/20110606 Iceowl/1.0b2 Icedove/3.1.10
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: GRUB Source code Info
References: <BANLkTinvh=Q5jW2n2TtXHBry_yiXbVOnrA@mail.gmail.com>
In-Reply-To: <BANLkTinvh=Q5jW2n2TtXHBry_yiXbVOnrA@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig761657DEAE5C2208E3777218"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Thu, 23 Jun 2011 15:44:47 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig761657DEAE5C2208E3777218
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 13.06.2011 12:13, Yash Jain wrote:
> Hello all,
> I am new to grub bootloaders.
> Very first time i am working on a x86 based embedded system.
> I want to activate seven segment display during the GRUB to display
> some boot info.
> Please let me know how can i add and configure a new driver in GRUB.
>
Have a look at grub-core/Makefile.core.def and hello/hello.c. It should
be self-explanatory.
> Also any hints on source code walk through for GRUB will be helpful, i
> am interested to learn GRUB in details.
>
> Thanks and Regards,
> Yeshpal Jain.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig761657DEAE5C2208E3777218
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4DX2UACgkQNak7dOguQglfDQEAn82LS9Fb+VA4D9M3V1C9/Riv
1wGiIPmvxjFydW257yQA/0zxIP/WJsKwJg1HkTQ8t29hjz/LafWkLT15vCrkaFBs
=S84D
-----END PGP SIGNATURE-----

--------------enig761657DEAE5C2208E3777218--

