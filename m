Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PTylL-0004DB-UX
	for mharc-grub-devel@gnu.org; Sat, 18 Dec 2010 10:31:59 -0500
Received: from [140.186.70.92] (port=54195 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PTylI-0004Cd-Di
	for grub-devel@gnu.org; Sat, 18 Dec 2010 10:31:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PTylH-0000sG-7n
	for grub-devel@gnu.org; Sat, 18 Dec 2010 10:31:56 -0500
Received: from mail-ww0-f49.google.com ([74.125.82.49]:57913)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PTylG-0000s7-UJ
	for grub-devel@gnu.org; Sat, 18 Dec 2010 10:31:55 -0500
Received: by wwb17 with SMTP id 17so1630336wwb.30
	for <grub-devel@gnu.org>; Sat, 18 Dec 2010 07:31:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=9M87IJKtUDhzq+qpyHq0Gq8wCUVWRbPHrLUD20AqA7M=;
	b=banQicnNlwT4ftOt+xpqutOWUkq6afvrB5fzIPLnykq4sUjmCgRSwFWbWW2NgMGmn0
	OWdYHwPJSXedmUs80J/6HWSLNxa4rmIL6GrnGmbDGtvx0t6RebQCfEDYa4A+ZEwrKbQC
	m3VwRPF3Yhh0IFBjW7rw6xvZX7+DiW2jwmf1k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=MFZvwzzso9ymwrgIxQJjDdE93HmMmYZrJnmiSLdXRuiYcz4nvA8xr8El/foQxdoDQh
	9TdCX8SVLiI23bL12qQ80zijlBeEKecAQjyqjykrrurJnmO1golIYc4LXKaX8rLqUMB5
	pV0oeeTxLMQMlayJUoYD/e1ot67pm7pIKi5MU=
Received: by 10.216.179.207 with SMTP id h57mr2634642wem.20.1292686313261;
	Sat, 18 Dec 2010 07:31:53 -0800 (PST)
Received: from debian.bg45.phnet (229-110.62-81.cust.bluewin.ch
	[81.62.110.229])
	by mx.google.com with ESMTPS id n18sm820864wee.40.2010.12.18.07.31.50
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 18 Dec 2010 07:31:51 -0800 (PST)
Message-ID: <4D0CD3DD.9040402@gmail.com>
Date: Sat, 18 Dec 2010 16:31:41 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101211 Icedove/3.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <AANLkTinW14RHKdZ++uN-pjnUnFmUGBjKMFOHkLZ360j+@mail.gmail.com>
In-Reply-To: <AANLkTinW14RHKdZ++uN-pjnUnFmUGBjKMFOHkLZ360j+@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig54B555E58B081D31224AE808"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Execute menu editor commands with argument scope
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
X-List-Received-Date: Sat, 18 Dec 2010 15:31:57 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig54B555E58B081D31224AE808
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/08/2010 12:32 PM, BVK Chaitanya wrote:
> Hi,
>
>
> Jordan_U pointed out that setparams command doesn't work when a
> menuentry is executed through menu editor; that is, using Ctrl-x.
> This is because menu editor commands execute as individual commands,
> outside function/menuentry scopes.  So setparams command does not work
> as expected.
>
>  =20
> Attached patch fixes this issue by executing menu editor commands with =
a scope.
>
>  =20
patch is ok. Go ahead for mainline. (if you can connect to savannah /-: )=

>
>
> bvk.chaitanya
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



--------------enig54B555E58B081D31224AE808
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk0M090ACgkQNak7dOguQgn/IAEArUNkZS5O0WuojFE4jtItvUUU
VKJdOO66um1aBmUXR8kBAIzP+/1Vpls+MQN117TaWlOenj+OT61S++6otrwTEvvD
=KNMA
-----END PGP SIGNATURE-----

--------------enig54B555E58B081D31224AE808--

