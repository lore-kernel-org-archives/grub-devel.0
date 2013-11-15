Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VhH9x-0003X4-TS
	for mharc-grub-devel@gnu.org; Fri, 15 Nov 2013 06:01:57 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41628)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VhH9o-0003VH-9m
	for grub-devel@gnu.org; Fri, 15 Nov 2013 06:01:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VhH9f-0008Nb-Si
	for grub-devel@gnu.org; Fri, 15 Nov 2013 06:01:48 -0500
Received: from mail-ee0-x22a.google.com ([2a00:1450:4013:c00::22a]:60935)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VhH9f-0008NT-Kn
	for grub-devel@gnu.org; Fri, 15 Nov 2013 06:01:39 -0500
Received: by mail-ee0-f42.google.com with SMTP id e52so988038eek.15
	for <grub-devel@gnu.org>; Fri, 15 Nov 2013 03:01:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=GUyxhGoyS+buvTyLGgoY00cqUvWFVAPfxo6zsy54cQs=;
	b=a6ofLH1xCKy1qpFyAA+cEt0eqJc6kZgj/sj/vBxsCE3WPeR5QHNYyjnml0rRb4mDsD
	UW9pD9YfvJWO3wbqyArocZO98H5NJDfUwfSGorbqI2Qopt/DhjF1N/KiDpueufAcbaRk
	9hdtdJ7LHxMX0NNXX0xg25jRfF+1kjogzyNtcb9oh1JhDvOTn1urCdSzNjVfnDP2aAPN
	R0PP8uL/vI/t7++cKuGLzgeLXv1wgG9unzYDe4L2HeICeOxtjszehyqW6sdgJlQQSRtd
	Q6XF7owCcckQn6kq2axtptqfk9iDzLp4k1/qi4q49SaoQ852KfNXhUAufZm7gpi1yZk0
	KtHA==
X-Received: by 10.14.199.1 with SMTP id w1mr2639413een.13.1384513298759;
	Fri, 15 Nov 2013 03:01:38 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id 1sm5291076eeg.4.2013.11.15.03.01.37
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 15 Nov 2013 03:01:37 -0800 (PST)
Message-ID: <5285FF11.7040004@gmail.com>
Date: Fri, 15 Nov 2013 12:01:37 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH 4/4] efi: On x86-64, align the stack to a 16-byte boundary
	as required by ABI
References: <cover.1384309081.git.josh@joshtriplett.org>
	<c4661d21b73f1b40a0da056b87ca867833c087a4.1384309081.git.josh@joshtriplett.org>
	<CAFe8ug-R2Y6ThW-udRi9UXBpgoEcLdsbORPwCrBgRugA9goEHA@mail.gmail.com>
In-Reply-To: <CAFe8ug-R2Y6ThW-udRi9UXBpgoEcLdsbORPwCrBgRugA9goEHA@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2KXOKPXJHNIIQUFEIVONI"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22a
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
X-List-Received-Date: Fri, 15 Nov 2013 11:01:56 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2KXOKPXJHNIIQUFEIVONI
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 15.11.2013 08:15, Jordan Justen wrote:
> You can assume that the firmware followed the alignment convention,
Never assume that firmware followed anything unless you have to.


------enig2KXOKPXJHNIIQUFEIVONI
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKF/xEACgkQmBXlbbo5nOsuNQD+IZiAzVRse+Obxc+FAfNcjL3z
2N28SM0fyxEa+ZmQ4QkBAJEvOhus2bSvfnT2DXSBVhNUxKkpYwiJ+GtwL2ElDQlC
=dA6L
-----END PGP SIGNATURE-----

------enig2KXOKPXJHNIIQUFEIVONI--

