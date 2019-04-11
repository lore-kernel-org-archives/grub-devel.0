Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hEaeM-0006Yi-1O
	for mharc-grub-devel@gnu.org; Thu, 11 Apr 2019 10:25:58 -0400
Received: from eggs.gnu.org ([209.51.188.92]:59338)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1hEaeI-0006Pt-Pr
	for grub-devel@gnu.org; Thu, 11 Apr 2019 10:25:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1hEaeH-0001bM-Lb
	for grub-devel@gnu.org; Thu, 11 Apr 2019 10:25:54 -0400
Received: from mail-pf1-x444.google.com ([2607:f8b0:4864:20::444]:42793)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1hEaeH-0001ZQ-6a
	for grub-devel@gnu.org; Thu, 11 Apr 2019 10:25:53 -0400
Received: by mail-pf1-x444.google.com with SMTP id w25so3531152pfi.9
	for <grub-devel@gnu.org>; Thu, 11 Apr 2019 07:25:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:openpgp:autocrypt:message-id:date
	:user-agent:mime-version:in-reply-to;
	bh=irjl7o4p6PSXQSezOkelZ6YcwKEe9Gdlsn9mzUxpfhg=;
	b=qiYREhdq5WBAYB/rd4cxcGDe6Vh3hKZjMFatnhlY3ZTzoCyhdZ5KqmOAgSaerRDo6Q
	E5r4kI3CCPRU6/CGubz+GFQcZiAda9u5Z7JHtuiyy7owG5mMG76EmqghQK02awnwvXup
	5Qv/NDPtLtVDNcrLKY88d1SFhKSbiHgPfuRBhnC8FPKefGI3pMdd/vXdooU7d7HHr7VU
	xUE26xFWk3l55CtnM7DA7jSH7QwXPo7HBZ3FHHcCY4i31M/KPTuMRnzyPZmhvImDEAK4
	z5nDBAb7qas2NGlEOnxcE/BP/KQkeqfwkJixymDkYe4lufDso9RvOljpNZUbhsiORl0X
	uBnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:openpgp:autocrypt
	:message-id:date:user-agent:mime-version:in-reply-to;
	bh=irjl7o4p6PSXQSezOkelZ6YcwKEe9Gdlsn9mzUxpfhg=;
	b=i5VSvB94bzzh/f0Wwa4epjlfy33jhGv6irOzC0bNBGe+8aDbOhfYlf8TJmDk13sV3w
	SHVeVXX/JFzMCLaCeQ61+BNTYt8pDdE4o3b//hksR6CK+S/LPWOaZsd6oP4pzmjFoq8a
	kK8ijmJ9fktjiVlrIisdyaCVVBO7ix5iKCct9wKMSmsMrz/NsbNBkEq/Jv0b5cH/tIWA
	mm3a+3RLcVQnVwW8EPCMP2DjzNJyyyObJCXocxRfI77JWGplLkUNNUVZlSchmRUQPKR6
	Dwx1vjBP8QAF3SFge3BwdWCDPsLaguDEtA5NVdym5U+M4FYh0Izb0L3iumphnj+Dmej+
	cffg==
X-Gm-Message-State: APjAAAW2uDBC5TTY5ghXkWJZ7MVBBHjbxHdF1AFM4+zTI+hhi4X3JW/s
	P+OJcE91euD1RW1BOWNhtU/slVz2
X-Google-Smtp-Source: APXvYqy68ByYInhk1EB5ElfMepEaZZr7hZ0pwhsanAJX+6PlznqZUIThIHNt7rL4MQm2DwdmiM6agw==
X-Received: by 2002:a62:4d43:: with SMTP id a64mr50787263pfb.157.1554992744138;
	Thu, 11 Apr 2019 07:25:44 -0700 (PDT)
Received: from ?IPv6:2602:ae:155c:6600:aab2:3f60:7b78:3c19?
	([2602:ae:155c:6600:aab2:3f60:7b78:3c19])
	by smtp.googlemail.com with ESMTPSA id
	b14sm55376682pfi.92.2019.04.11.07.25.42 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 11 Apr 2019 07:25:42 -0700 (PDT)
Subject: Re: [PATCH v2] Optimization calculation expression of FOR_MODULES(var)
To: grub-devel@gnu.org
References: <1554971987-44519-1-git-send-email-printer.wx@aliyun.com>
From: Nick Vinson <nvinson234@gmail.com>
Openpgp: preference=signencrypt
Autocrypt: addr=nvinson234@gmail.com; prefer-encrypt=mutual; keydata=
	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
Message-ID: <706f503c-9c43-891d-6459-1954c8a4206a@gmail.com>
Date: Thu, 11 Apr 2019 07:25:35 -0700
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.6.1
MIME-Version: 1.0
In-Reply-To: <1554971987-44519-1-git-send-email-printer.wx@aliyun.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature";
	boundary="r06gTCIrZ4roPjsYoLVGjSyYvNcccCJep"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::444
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 11 Apr 2019 14:25:56 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--r06gTCIrZ4roPjsYoLVGjSyYvNcccCJep
Content-Type: multipart/mixed; boundary="VJGsX2s9NDM2FjjmlTTADjMhSh3VutTdA";
 protected-headers="v1"
From: Nick Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Message-ID: <706f503c-9c43-891d-6459-1954c8a4206a@gmail.com>
Subject: Re: [PATCH v2] Optimization calculation expression of
 FOR_MODULES(var)
References: <1554971987-44519-1-git-send-email-printer.wx@aliyun.com>
In-Reply-To: <1554971987-44519-1-git-send-email-printer.wx@aliyun.com>

--VJGsX2s9NDM2FjjmlTTADjMhSh3VutTdA
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable

You cannot remove sizeof(A) from the expression, as doing so may cause
the updated expression to compute a different answer.

Consider ((H*)var)->size =3D 64, B =3D 32, and A =3D 64.

In the original form, you have the expression (64 + 64 - 1) / 64 * 64 /
32 which equals 2.
In your proposal, you have the expression (64 + 64 - 1) / 32 which equals=
 3.

This could result in incorrect behavior later on.  If I were Daniel, I
would want to see something that shows the change in behavior does not
result in incorrect behavior.

Regards,
Nicholas Vinson

On 4/11/19 1:39 AM, Milo Wenxiang Niu wrote:
> From: Milo Wenxiang X Niu <printer.wx@aliyun.com>
>=20
> It's just to remove the common factor: "sizeof (grub_addr_t)"  from the=
 numerator and denominator of the fractional expression of next var.
> Let me explain it:
> Shortly:
> 	H: struct grub_module_header ;
> 	B: grub_uint32_t ;
> 	A: grub_addr_t;
>=20
> Thus, original expression can be expressed as:
> 	var =3D (H *)((B*)var) + ( offset_exp ))
> ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
>              (((H*)var)->size + sizeof(A) - 1)    sizeof(A)  |
> offset_exp =3D --------------------------------- * ----------- |
>                       sizeof(A)                   sizeof(B)  |
> ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
> Remove the common factor "sizeof(A)" of fractional offset_exp, we got t=
he result.
> offset_exp_new =3D ((H*)->size + sizeof(A) - 1) / sizeof(B)
> 			   =3D ((struct grub_module_header *) var)->size + sizeof (grub_addr=
_t) -1) / sizeof (grub_uint32_t)
>=20
> so:
> var =3D(H *)(((B*)var) + ( (((H*)var)->size + sizeof(A) - 1) / sizeof(B=
) ))
> That's what I do.
>=20
> Still, the new offset express is meaningfull:
>     *numerator: ((struct grub_module_header *) var)->size + sizeof (gru=
b_addr_t) -1)
> 		it present the offset value united by byte.
> 	*denominator: sizeof (grub_uint32_t)
> 		it's means "struct grub_module_header" aligned by sizeof(grub_uint32_=
t)
> ---
>  include/grub/kernel.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/include/grub/kernel.h b/include/grub/kernel.h
> index 133a37c..b257224 100644
> --- a/include/grub/kernel.h
> +++ b/include/grub/kernel.h
> @@ -104,7 +104,7 @@ extern grub_addr_t EXPORT_VAR (grub_modbase);
>    var && (grub_addr_t) var \
>      < (grub_modbase + (((struct grub_module_info *) grub_modbase)->siz=
e));    \
>    var =3D (struct grub_module_header *)					\
> -    (((grub_uint32_t *) var) + ((((struct grub_module_header *) var)->=
size + sizeof (grub_addr_t) - 1) / sizeof (grub_addr_t)) * (sizeof (grub_=
addr_t) / sizeof (grub_uint32_t))))
> +    (((grub_uint32_t *) var) + ((((struct grub_module_header *) var)->=
size + sizeof (grub_addr_t) - 1) / sizeof (grub_uint32_t))))
> =20
>  grub_addr_t grub_modules_get_end (void);
> =20
>=20


--VJGsX2s9NDM2FjjmlTTADjMhSh3VutTdA--

--r06gTCIrZ4roPjsYoLVGjSyYvNcccCJep
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE18QFYzlwGKI8bhHQAGpoeGzkaOIFAlyvTmUACgkQAGpoeGzk
aOLzbRAAjFZIPwViRtUzO96zglgYTGF5NQnYG3YM5xWwoinT352Tm0W6+PW5cbiN
eP4DUGiPoEH9VHiOfEdk2aaRt56qliNJekHtZO8Kkq5Qrge0aPK+w/20gIf4Z/HP
MMw9jUzBP5rEw2gy5IQmQYKtX0JUuQtImi1yO4pPLxONB0DVZO10QSyoMRWmQejp
jb+y5JZDs1+2v/RimDEruvzb1tvzpxrQ3cEjNxK2Wx7KivNnsVb7Sf5zXn3aK2us
/MEapMEg7ZiN2YGSB2/f/3ud+Jp4Hc8ltQRELIhyY3ZzxpceUou5nFekhMbj3xkp
yQTyD+kk+z+xhHBYU06q4cAFucNU51lkJC6/aPdIwVZZpowyeEk+uYzEb4q5TCz2
k3Ysf13dr6xyvI8+N4twu9us+gn5Ri9L0ZCMWv5Ci3IawAtGbAi3XABocIlu0z45
VDP3EiMyahHO4mvzvrkKrytfVpfZEUBkHnx22xTzb65Dx0rgkFBp+Sc9Rx9s2/kh
Hrr4ZbPVPn8WPuPfJGrwDIYbQqoGHoYDK5XlfLJgRyY9VS2kzTIwYRYtg7UDN9FW
ob6eBGfiObqQjns9VaqHNMFftuwP9q5lxu1mMNyZK9V/ipaw/u3tEbyTYQQxBTLU
MuyEBFMpFiwvZIITPcypSWCD9CQZuBY6F8WAxupAftFSHpAQ1OE=
=NqHi
-----END PGP SIGNATURE-----

--r06gTCIrZ4roPjsYoLVGjSyYvNcccCJep--

