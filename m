Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CCC79C25B75
	for <grub-devel@archiver.kernel.org>; Wed, 15 May 2024 17:00:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7Hym-0001h7-UY; Wed, 15 May 2024 12:59:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mat+grub@neutrality.ch>)
 id 1s7Hbl-00020o-Vv
 for grub-devel@gnu.org; Wed, 15 May 2024 12:36:02 -0400
Received: from mail-4323.proton.ch ([185.70.43.23])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mat+grub@neutrality.ch>)
 id 1s7HbW-00055w-7E
 for grub-devel@gnu.org; Wed, 15 May 2024 12:36:01 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=neutrality.ch;
 s=protonmail; t=1715790941; x=1716050141;
 bh=qQbHzjhQwq2hNAcmTgNCsL8qaaGu2WSYT70923iJc3s=;
 h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=Mog60a3GvQNhkXTzjH8sVubKG8/lJ5ynLEpTcEUJ3cFLToPeIJjuMjMxo4YNCN8So
 kfPKsPyZAoBHWe7Vh63L3y+wW4/nneG9SJQUfRTP3sMh3Luq0rxBLEzdy7ZhCHEOiS
 z1bqjyUiZBHnNo1YmT5zHB+gjkjfUh/ZgnE5bLhc=
Date: Wed, 15 May 2024 16:35:38 +0000
To: grub-devel@gnu.org
From: Mathieu Mirmont <mat+grub@neutrality.ch>
Subject: Re: Re: [PATCH] elf: accept elf files without section header table
Message-ID: <121928e5-10dc-437c-8c7b-23bbb49ba121@neutrality.ch>
Feedback-ID: 17506550:user:proton
X-Pm-Message-ID: d1487e4adbca241a9feb110cebdf4810e7eaef7c
MIME-Version: 1.0
Received-SPF: pass client-ip=185.70.43.23; envelope-from=mat+grub@neutrality.ch;
 helo=mail-4323.proton.ch
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 15 May 2024 12:59:46 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============2220126498648355635=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--===============2220126498648355635==
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha256; boundary="------b8815ebe0e90410b1433cb141021b265efdfa422d2c95a433bca237161c5a33c"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------b8815ebe0e90410b1433cb141021b265efdfa422d2c95a433bca237161c5a33c
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Message-ID: <121928e5-10dc-437c-8c7b-23bbb49ba121@neutrality.ch>
Date: Wed, 15 May 2024 18:33:44 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-GB
In-Reply-To: <CAEaD8JM0CRRVwLs0o228NipOA5h1jUqmT2=F8n_xOJHQFsFu9A@mail.gmail.com>
To: grub-devel@gnu.org
From: Mathieu Mirmont <mat+grub@neutrality.ch>
Subject: Re: Re: [PATCH] elf: accept elf files without section header table
Autocrypt: addr=mat@neutrality.ch; keydata=
 xsFNBF32tJEBEADAh5ZO9GABrsJg0+3iYV/5EDGlwtmh1ohlgeLhz3Y13k/jHWqwUTnpLOv1
 0Lc9tVwhvkGoUg/hU0I81UZgzj65TZNRWb5yVbFPNek6mnAR3l0NibEVUGEAhUWX70Hu3mKi
 mI2SsKs2X1ISAQJ/EtV0JL+2qEjJvjuKOEEDcCyYt5zc4SCSKh7+th/piSerKcvPfntlrn7w
 T4yUQZZbUS+Ce0uhm0+2RvP3rUpaILUj/7u5THP76/sr9hxr9uvikC3CIKOWeO+h15AjhSbA
 bAtMSQB/FAz8frtTdQ444hjl0qfkMQ5pxgGPqI8jaGbrQGEAFbwE8qY602sE2Exd/47216fk
 ltx/UXK/xoTATlokipaNh3yaz1a+/oJH080k14VgzoZYODKQVEpKvQJfRuGXyyYmkQbwE3lV
 GOjZ12nUkuBLM5ixtg4JbnnE69BqadwjrzGuc6u378wb0y6UhfgGIdCiTm3ath81yARpoSwZ
 GHy56SJ6ovX5eapsoRVYIODmB0OmW2LH/hhEtdGAO98eiGPWHFQq6hQu2xkF/bHWDiZNhQML
 HEj9cFXr17en4TjvA1EjHlnRij8Ci6zwbpV9L4aqauGXH40RukRuMK0G3DbdboAmaOztPXcu
 aktXqyyZizYsf2Nu9os+jCXsrloHcS6DIGJJrPaTWM4cmHYsjwARAQABzSNNYXRoaWV1IE1p
 cm1vbnQgPG1hdEBuZXV0cmFsaXR5LmNoPsLBlAQTAQoAPgIbAwULCQgHAwUVCgkICwUWAwIB
 AAIeAQIXgBYhBBr6IE/rEHuXPDEbl0/kYL88gET8BQJls6cCBQkJniXxAAoJEE/kYL88gET8
 tlEP/0EJROOfHi7MNFdYWOxjDn2eQTLHW33FEuivck07aWcpDj8MfpVyVuhXemVcvFFh6nVY
 RgthGK56bKK6JnV5+6axEJ+GwW12SN2t44PGdPmni9U2PW1CyFTl1uYwIhm6TdbMFgvrX8ex
 7wvXJfyER08MZS6cjCRzTx09RQHN+CBrtKCo2kJ0RHJ/2V2dEAzbqFTvd3DKr/QzOHbE+7dh
 j+GMDtJkaL/Z5AJ4na7L25UuWg310kN/uQeSiEOdFZDgPMdt1F0lsCHgA73VjQDffm06isGh
 uq1GVHTv97EMWWpl+cLs37WCewJii+UIJW5W7ffDNZp5xHqTYod86t5Ol3ElTCuSEL8LcG8x
 avC39IohjZQ9ZqgCg7pVdTiekcqzHZWUAMeUQaU7H/6aN8vtt06GNqlHikEOTEsqYcE73Ur9
 TOMtNYntvVzw0K4O1tZ7XYuJis4/4JVg0QeWSEc8sHkM93jILq5WrJC/mMlerq8K+2KnLOuU
 lfmLEqAw6mQ5eBjyZwzKmU0fMFHxjBwdxrkcYseXdCVfigSisxPWSY8jZLD/dz1Nak7rDAv9
 RRKZw4q9T1LDqdmnbJ/M/qwf5HE1RW/KHMikE0gseCnM8rAuJDhd46URzQeN9yF61lM0Go5P
 oz8BrnhwHlds0i7MMfZ9LwqPyAGM4rJgYzZWend7zsFNBF32tJEBEACdntkuF8T+qUNLO/Uv
 Es+5quoys5xtopQ1ybdqSmsABskaPYNXZC9DK6Z7LBgW/LwPUnzyCPna8Dek9n5bKUgC92pU
 g6o78KhcRxyBEZ+lRhjXG3CrogG0G8Pa53N4KSUHhNHVOBYv7ZLELCH6QX/JpRjZW8UjxL/n
 cSm8/ccqwWM9iBJPZGDFWSucpom1H7yWMHdAClh5dEAHr5GWvOB1QMmD74mqxu9VyOIXpHLL
 Ce3ErhcZrjTkBZ0s4qbVXjINUPKnbmyWPY+t6qYlCm4Q4F/DPXyyVVOU8W1SOy0oV5nGvvsI
 6GJt/+DTYXa6F9eczxoPLHG0Mu9VSgRTmDBgJhZd70s/lYNbpNOylSRC1k6iS4sVfm5UMRQk
 rhtrY0r/3HXfXGo1WCdWu3IxJ9dZrtsFldAoAqubMl7UdsV7OiW/9u/CYONlOoiIx7WQJ9TN
 qzKM5AkQJuBO4Aq8Q4whbueNMqsRi1d1pwdbKB+/VOH1a1PgVCMQH4FcibnsAmR1ubO+AuGB
 AgSzyeM9Mwa9wEueB9pA7o05QrW7K9N+crAdPYjT1aA6GCr99+k+bb1DUPEXmwoRtM4eOjTm
 jg6YlGp7V0cuhlwrrJbR2dUIc/k7dpw4bi0gQ20ZIagEkXZnxlQsh/2PMjAJwOtf9c7WB2AN
 vEo/NK/6Sa+z0u2j6QARAQABwsF8BBgBCgAmAhsMFiEEGvogT+sQe5c8MRuXT+RgvzyARPwF
 AmWzp04FCQmeJj0ACgkQT+RgvzyARPyPdxAAjKo73QcsLfBByiohuohsatYuGOyV1I5g4QDk
 5nCnhaGI2VlLrQjwT8FE9tQomap5VQB0Em6yOgrDKIrFhsdZSyvNHE4Y1oYsCR8Fl7Kbbrwj
 jl/yBvsAKquPEsV5H6WjGXmtjMIWm6lJpqGoj3dKM+pZVVK5QFdC3IQEzb8p79+XpZyM/IXf
 u00EGrj7WRzAYIBCKaLCWoQjDDOClosB9OXPkboJOHuRy6lRMo9uU6702BJhMHoreiJa3+6Y
 94uW2C28Gz4Y74aHf/5Fh7UJrYmvzpCKa5RhqViLNJIBwNgAl8PAg4tlzzgPs9JbhqPZxaH7
 nR+5qtYCVMVrvIVE9aSzNQj2rj3Q0dKP55dNEHjYv9iU9Vs0A/Pb8gh38A/yy+m14NiOHT1z
 D8EEKgLnfri9604HTgr2+9h7GoR/uaURteylTbWYZc85YP0ZyvEB6FEI3vh0sPyrGVDf6GF1
 XkkE7Us7xD1no9SultK9NtsZnqhV6jWrx5vmDro11fFlHpAU4+VtCTtNJB4J9aQXEDc/bfWo
 HIuoOyVo5Nh/2GJlRrbhMbY+om/8HzfTz5wutEJmChwrDBYJIM+iQsPXN6576l8QEZtxmndY
 8tbi47wbi11gkJEWG6GVcfqNY8g2+Dh7JQDYqmedRoOizXaqTjP5D1N5MScyngPvSq2vn0I=

 > Hey. Can you describe what exactly are you trying to solve?

Sure. Sorry for the delay it was the kids holidays and I wasn't 
subscribed to the mailing list.

So we are building an OS that uses the seL4 microkernel and follows the 
multiboot2 specifications. The OS is fairly static and all components 
(kernel and user-space tasks) must be loaded at fixed physical addresses 
before starting the kernel. Everything is bundled as a single ELF file 
with multiple segments that grub used to load at the right location.

There have been changes in the grub ELF loader that make it reject ELF 
files that don't have any section, which in our case is a regression. 
Our ELF file does not have any section and does not include a section 
header table. This is perfectly legal as per elf(5) and is correctly 
parsed by readelf and objdump.

This simple patch makes grub accept ELF files without section header and 
in this case just returns 0 sections found.

Cheers,

-- 
Mathieu
 Mirmont <mat+grub@neutrality.ch>

--------b8815ebe0e90410b1433cb141021b265efdfa422d2c95a433bca237161c5a33c
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: ProtonMail

wsBzBAEBCAAnBQJmRORYCRAS5+jKQRyl0BYhBHKiMxHQ8nN3knnycBLn6MpB
HKXQAADmdQgAjV6rFxFjzffef7byupxLpIVWPsiEikLOHBq0byD978hb9zUB
w7h22jdMi3ZeC+V6LTyOJvABlS1MIG0LdSVLpAjZuXIwppuWu+oHbyFh9ecd
WEths0u2qtUH3KbDyPrrV3/nUK0rnD4RMbyOVtq75icQtiApPTGhf8Kqv6Li
Cw2SlOB5JuGvX2Fd0o+kLcmMdFjoTM/NNdnSwwCrmRBX4x/sJNQUvfCSU0BF
VdiHZVZxeNKJ9p4Kbiw7y4dlHt6/Gde3WL3EcHMSjAgY86v1JSlmkCT2jiUO
vmbO2Y9AIdL+I4lIq9ga9FaxpVs/wTbR8uhzrWNtBgVmZQI9J3UOhw==
=jPQa
-----END PGP SIGNATURE-----


--------b8815ebe0e90410b1433cb141021b265efdfa422d2c95a433bca237161c5a33c--



--===============2220126498648355635==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2220126498648355635==--


