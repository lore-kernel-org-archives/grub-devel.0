Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jEWeR-0006Cz-6C
	for mharc-grub-devel@gnu.org; Wed, 18 Mar 2020 07:14:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39344)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <olaf@aepfle.de>) id 1jEWeO-0006Cm-AN
 for grub-devel@gnu.org; Wed, 18 Mar 2020 07:14:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <olaf@aepfle.de>) id 1jEWeN-0004UF-Ah
 for grub-devel@gnu.org; Wed, 18 Mar 2020 07:14:16 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::9]:29079)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1jEWeN-0004Mb-42
 for grub-devel@gnu.org; Wed, 18 Mar 2020 07:14:15 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1584530051;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:
 X-RZG-CLASS-ID:X-RZG-AUTH:From:Subject:Sender;
 bh=gvEb/Z0OqXLIbXloiZpj9gsfsV6neTV6A6IatmeaEsw=;
 b=Hy3C1m5puxJHSJdu8ES/udUxgupHGxYvIFjz0mC9ILc8tBEYkkwPBAbUedJWEJB8sn
 H3bqNJUFR0C5hDduwPsFlqDYnqWWD/r139nGYQh1bvq0QALY9tkkOAK6q508Vy4W+HmW
 iRC29dZZilBcvxI6puCwokBC0IqxiHFKJZEYhlkecs3NcH+S2GEplN+eRs7cdLHL2NIN
 0jHrYpHC/WToSJqIOpzuZMvQrn5scYnhxsx0VUlJ4e1xDkYfUWlLsn9KqEm0Zcjav3HD
 yh2zV5grsEc2hukgI5nlfkYY3lZoywd5lWhyOltToFdJt4YOkLz7j4vh9HuxsG0lM3PA
 w0eA==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QED/SSGq+wjGiUC4AUztn93FPS2dyuY8lkTg=="
X-RZG-CLASS-ID: mo00
Received: from sender by smtp.strato.de (RZmta 46.2.0 DYNA|AUTH)
 with ESMTPSA id u021a0w2IBEAGtR
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Wed, 18 Mar 2020 12:14:10 +0100 (CET)
Date: Wed, 18 Mar 2020 12:14:01 +0100
From: Olaf Hering <olaf@aepfle.de>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, phcoder@gmail.com
Subject: Re: avoiding quotes in kernel cmdline
Message-ID: <20200318121401.2362fe47.olaf@aepfle.de>
In-Reply-To: <20200313142633.nm2iggabojsledf2@tomti.i.net-space.pl>
References: <20200313120250.7d0eb886.olaf@aepfle.de>
 <20200313115932.4dgu3plhwdovmy7r@tomti.i.net-space.pl>
 <20200313133212.0671603c.olaf@aepfle.de>
 <20200313140757.jsdm4c66ag6pozir@tomti.i.net-space.pl>
 <20200313152008.52bd938c.olaf@aepfle.de>
 <20200313142633.nm2iggabojsledf2@tomti.i.net-space.pl>
X-Mailer: Claws Mail 2019.12.31 (GTK+ 2.24.32; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 boundary="Sig_/ixArqY3NiAdQYJmYryFQfoO"; protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a01:238:20a:202:5300::9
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
X-List-Received-Date: Wed, 18 Mar 2020 11:14:17 -0000

--Sig_/ixArqY3NiAdQYJmYryFQfoO
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Am Fri, 13 Mar 2020 15:26:33 +0100
schrieb Daniel Kiper <dkiper@net-space.pl>:

> Adding Vladimir. There is a chance that he knows why it was added...

In the end this knowledge does not matter much I think.
I sent a patch to fix the bug.

Olaf

--Sig_/ixArqY3NiAdQYJmYryFQfoO
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAl5yAnkACgkQ86SN7mm1
DoA8Dg/8C0EU2jcPU+NzXT2t5Rxz2FmK29AFhC0rzgVBn07qCzE5+ntzPw9dOMxu
29mD68+djOQoGlYr7DG5Jku4p7SEb62QJ6tHURZwyyLWiR2WO85Iueeejx7kUwUB
Uga3tRqgnXHPAXOcAGa3gMgSQa8tw8qQS2xibWdxiZEOqeCelG3HoN01h13PKUqW
2s6ThTbcCKA7Udtw2tbLkrFvkKZhYehLI5nJy8KIDcbKwwvdFvYb+edk3S3h2NqP
2j4PARJo/jK46KNhtmYvVsMe8xF3srTpc9XCjmkCfJxIwCSoN0VUMSOOfVFsX39i
RMsgVz9YnidRHTEgw2Pxmmh447rsNX4IfViK/14gVPTSaFdSv4RVRdYx/YqH6cJW
jWA85ow2eh6mK78BFGVBidDgBg9LaPfXo5bEwIU+u8QWdHszzhtYCF7+5uLmqpSz
PUg6m6QUQLZ2kRrGAYv40Wa8CQexv22zFMfSxSwJZmpnb92/fyvU4L9ThXSyBLOE
kk5YfXvvQ4N0AnSCQ2FQUPpRWnDcF+S/hj914vn68KGYMg6tW57aRGT8AMrVaGwm
kRR8D85OM2s0k8DMeFDxri8PoeDp2S6yCYHUEhKM+FykdKTys9ZN1qPfxIAZhRmR
XC7lNpl2XpOjFpTwc7Gj8ojQJtcvWB8519zS8727WnuJFbsO7ho=
=v0rB
-----END PGP SIGNATURE-----

--Sig_/ixArqY3NiAdQYJmYryFQfoO--

