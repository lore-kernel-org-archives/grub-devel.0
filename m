Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KFAd4-0006Im-R3
	for mharc-grub-devel@gnu.org; Sat, 05 Jul 2008 12:28:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KFAd2-0006Hg-FP
	for grub-devel@gnu.org; Sat, 05 Jul 2008 12:28:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KFAd0-0006Go-Je
	for grub-devel@gnu.org; Sat, 05 Jul 2008 12:28:51 -0400
Received: from [199.232.76.173] (port=33820 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KFAd0-0006Gh-Bw
	for grub-devel@gnu.org; Sat, 05 Jul 2008 12:28:50 -0400
Received: from mx20.gnu.org ([199.232.41.8]:21968)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <lordhabbit@gmail.com>)
	id 1KFAcz-0007Wa-1L
	for grub-devel@gnu.org; Sat, 05 Jul 2008 12:28:49 -0400
Received: from nf-out-0910.google.com ([64.233.182.190])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1KF7nW-0001r4-HQ
	for grub-devel@gnu.org; Sat, 05 Jul 2008 09:27:32 -0400
Received: by nf-out-0910.google.com with SMTP id c7so418383nfi.26
	for <grub-devel@gnu.org>; Sat, 05 Jul 2008 06:27:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:content-type
	:date:message-id:mime-version:x-mailer;
	bh=W3+XLMwiz02M4Cov4lCFkN7v9+YWB9+wQDT+00x5VSY=;
	b=W0+ZzvOhK6fXfsdUT6ZfqserNK3QmzWNhtOoLE6MzHtAjKc2uXZXJt/SVugajZP/Nn
	6tmSH431RCTARtunkJevbOM+LOR2FzUjAe7UMjRrSHcxmap7Mn3Zy1WoMkuROEoD6XHw
	/aqn0H43V7fR6wrr8fcG9V3VaqPMHC76rbQ/c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:content-type:date:message-id:mime-version:x-mailer;
	b=Yi3YhZnVjFtKmzureDGQO40MSotIN74H+GhDOuUUGujfGoOPw9o4WYEt8Zw82CbAP+
	/iO1/1wGLtdhO8n8MH5sKUWFOPWDIYRer0+sN4NAlr2JHMFu/nlhNY6xIBNqqFPKpmFz
	EALdD9orq2Kphzj1k0TQEL0Gt2cVuSGuHW1Wk=
Received: by 10.210.118.7 with SMTP id q7mr1247004ebc.99.1215264449207;
	Sat, 05 Jul 2008 06:27:29 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id u14sm2461403gvf.6.2008.07.05.06.27.27
	(version=SSLv3 cipher=RC4-MD5); Sat, 05 Jul 2008 06:27:28 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-qWqkv3IWIv+nH7gY4NJt"
Date: Sat, 05 Jul 2008 15:27:56 +0200
Message-Id: <1215264476.26019.160.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 2)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Endianness macros capitalization
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 05 Jul 2008 16:28:53 -0000


--=-qWqkv3IWIv+nH7gY4NJt
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

Just my two (euro) cents: why are the endianness macros written like
functions? I'm talking about the grub_Xe_to_cpuNN family, which look
like function calls instead of the macros they are. Shouldn't they be
capitalized to GRUB_LE_TO_CPU32 and such?

--=-qWqkv3IWIv+nH7gY4NJt
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASG923KSl+Fbdeo72AQJgwQ/+Pj48juWRj6dWaGkN8oO3uzwcQElKw2f2
x8mFr84V7XR03tDdnm3GX72pKzs1k8gwuuKYFPwGGWo2vPBiQUrRMqoO/LVPiYKa
ii6g/ff/HtuAMS3lGnyN+3Hc/92Qd5fi21oS/p4Svec04CSbY7VdR/Vld24OMDIv
6r2owBGhiLfw6tmBc1qL7Q6Kdj9+85MIjRxELAOaFcLusjXH32IXB2z1Pd+jZkm0
Okyf7FjR9ddIReImNMzeSJn/6LeZ9fukGM28kMzOVa0zlwnhyWy7uGQPstC1yQvr
prnwXAUbySQp95HUmwiePgwdsd5OtRGhcIiN1ZU4St8wn25A8pASBgh4VmmciStl
KIcOo25oJw/afzHPJ4jab32p8lZjXQzj47Wjsf2Z5vkeNdWX1qtHrTDdx+EclU36
GAILYs7RDneeK1hovFvWBvDYESP0XJfGspO7hAmx+rBP0bd5QOhc8imeoI96ewb+
rHgTfC0fggHsD77N5pHh3ixMMimSRi6c8ZbBNhlwJRyU6VUyKBj5fahKOex1xlU9
9i3k1Fdnr6avvXEUgDzvBJkiV8tpPZxZNyXo/qGzgTQCD9WAh+bzqUUj5/ESwqow
+HO7uzssMHgaTkVa7HMpRQ7s4ZpCJuARLtKlgaUmUZyvRwxHH1+AaiLi97G2fPFG
dOOTlr9Ca7I=
=BvcL
-----END PGP SIGNATURE-----

--=-qWqkv3IWIv+nH7gY4NJt--



