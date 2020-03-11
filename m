Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jC3Uo-0002Hi-5h
	for mharc-grub-devel@gnu.org; Wed, 11 Mar 2020 11:42:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59470)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <olaf@aepfle.de>) id 1jC3Uk-0002HY-Qc
 for grub-devel@gnu.org; Wed, 11 Mar 2020 11:42:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <olaf@aepfle.de>) id 1jC3Uj-0000h5-QX
 for grub-devel@gnu.org; Wed, 11 Mar 2020 11:42:06 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::12]:13395)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1jC3Uj-0000QD-4X
 for grub-devel@gnu.org; Wed, 11 Mar 2020 11:42:05 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1583941321;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:
 X-RZG-CLASS-ID:X-RZG-AUTH:From:Subject:Sender;
 bh=4gibs/qgtHh8MQMGxB7GcxNziCH8NRWIck+YMVHo+Mw=;
 b=JPxObBURckUw8OSW61TJO7dACzTjtMZFUs0rD9+SvhMshrL3PWtMLzKBnJ3vdn10uJ
 fEjxzTy3Tl7MbfAahRZe7ejdxPMO+J3/zgMiVm85pupVXVM8it08+g0UHnCtl8lF86V7
 7xy0DUVbwNTWlj2ZZNcPOeqa4KeQrnNIO86Ze51fFS1rFIJHNRTCXSVPoAVv7MVB9yYf
 v7opTIDbEjGyCzuNMmZ/JQFuSPG3XwpNRC9mnGVoeUH0EuoIecmxc+M0yFHplqfCmHug
 6VBnpVjp5Q0KsMpkS+tC+4kIH4zBhrYM4j1pKYYOeD+R2Qv+SAYZnifoQH0NSX3cAyKQ
 amsg==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QED/SSGq+wjGiUC4kV1cX92EW4mFvNjTRB"
X-RZG-CLASS-ID: mo00
Received: from sender by smtp.strato.de (RZmta 46.2.0 AUTH)
 with ESMTPSA id u021a0w2BFfuovp
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Wed, 11 Mar 2020 16:41:56 +0100 (CET)
Date: Wed, 11 Mar 2020 16:41:49 +0100
From: Olaf Hering <olaf@aepfle.de>
To: Javier Martinez Canillas <fmartine@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>, pjones@redhat.com
Subject: Re: compile error in master, restrict is missing
Message-ID: <20200311164149.5763e1e5.olaf@aepfle.de>
In-Reply-To: <c55d2220-f79a-803f-8681-7e57bfc7821b@redhat.com>
References: <20200311084433.65e9d369.olaf@aepfle.de>
 <20200311103908.comjbljgbtyfrnsf@tomti.i.net-space.pl>
 <20200311115957.6aa21344.olaf@aepfle.de>
 <c55d2220-f79a-803f-8681-7e57bfc7821b@redhat.com>
X-Mailer: Claws Mail 2019.12.31 (GTK+ 2.24.32; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 boundary="Sig_/s8+/tgZGW082mcXgHjyimwR"; protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a01:238:20a:202:5300::12
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 11 Mar 2020 15:42:08 -0000

--Sig_/s8+/tgZGW082mcXgHjyimwR
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Am Wed, 11 Mar 2020 12:30:01 +0100
schrieb Javier Martinez Canillas <fmartine@redhat.com>:

> +#if !(defined(__STDC_VERSION__) && (__STDC_VERSION__ >=3D 199901L))  =20

This does not help. I have seen similar code in one of the zstd headers.

Whatever the outcome will be, it should get a 'Fixes commit d5a32255d' tag.

Olaf

--Sig_/s8+/tgZGW082mcXgHjyimwR
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAl5pBr0ACgkQ86SN7mm1
DoAF8RAAkLkxCjB4DKrRtKd565IW6E/pSLkDLZAcn7lSALp140wKCTeN2wlL5e3L
7H563HiJSYS5VbuCRALFMDYN5/NFQrdyNG3tLIYKUQolqr/ptu6u1hpnXWqj7igp
MUBUEZlqp7wnS/6uAZCdZE84/pUbVnBJ0WflQIGGUFCrpIRNUuH8SNa84fBC2rMu
Bxtu2GwTuWVDfgw/YFLS7lJm6aAoAo6B12bgBxs2IX2Ynu0OBzYTa+vqlt91xg7n
EcAQOPuaNbWrSSfmr8wRfUEjtq9RFgOY1h1tyxPJzi8QCROMqLGKZoWapS+Dyu2V
YUnxcAcjx/GrKvB7ri8GePLm8/yqa7Ds+EYYXr3t41kJe3TlFo5R4AJsXBQQuMyZ
8F9TKALjzgC4fy/ClHzRr/a/8zGuS8XqLE9VAyonHuu06DNnVrEmk8S9QxwgDHi9
DQo7yNh1LCcbjf3nDslIEYmX+J/fs2F7qzmUdHtFxzgF927ClDkrzn9ZYW6Rftlf
3R/XMksZ/mcmz8+dF8FBlhYytFjqwm46QiublPcjmBKFYRPXsNBFIJnWB9MUdgab
QN0yuxNEaDolyysRDgWHEYYo4/SuTINAVyI83VLQTJkU3tEgmWK0QFK4SUwwYxAu
dyQWvIsnHiXE9NSPdMd8BUjNvCgdSbbGkcc/LuRcGx3ItOJF/2k=
=NfCm
-----END PGP SIGNATURE-----

--Sig_/s8+/tgZGW082mcXgHjyimwR--

