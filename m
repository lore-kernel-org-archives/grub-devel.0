Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UPLTk-0005kM-5K
	for mharc-grub-devel@gnu.org; Mon, 08 Apr 2013 19:28:00 -0400
Received: from eggs.gnu.org ([208.118.235.92]:49421)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UPLTh-0005je-Ts
	for grub-devel@gnu.org; Mon, 08 Apr 2013 19:27:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UPLTf-0001fj-Id
	for grub-devel@gnu.org; Mon, 08 Apr 2013 19:27:57 -0400
Received: from mail-ee0-f43.google.com ([74.125.83.43]:62719)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UPLTf-0001fG-C1
	for grub-devel@gnu.org; Mon, 08 Apr 2013 19:27:55 -0400
Received: by mail-ee0-f43.google.com with SMTP id e50so2558577eek.30
	for <grub-devel@gnu.org>; Mon, 08 Apr 2013 16:27:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=WYAdtX2O9VZMIADLAdsWg4JxCHuw2ZCRcavWvS/tDvA=;
	b=iA919t8ulNDrRzM2KmRPnpW/0coz/eKNlLdAhoxibHWUb2tMi7nedsqeJChjUf7bX9
	rAAqnMaQc8o/tTECDGwoxn39u/VzSpiB4/TNVHwDHpmLpPuFRFZYbAhrIcv+ZlVetDms
	600encQxmQTMoE1jOMfRk7jffiCXcc5y5weS6qQz1nqwgc8YsEnFYw+ZmeapX6GUFtKg
	qnluxRHf9AW+jZh1QMwsZBkdzaZ7a7VJFFFo7QbNU2U4IS5ALErBbb3+xaRBgcCo7VvJ
	QuncuS5ZC8SZbPrlFmao5ZgO6mS2Nzeu1mVeKLARCTVXV4erpyFMSfpnwOL7vQTUyYNY
	u2gw==
X-Received: by 10.14.207.200 with SMTP id n48mr41306424eeo.4.1365463674095;
	Mon, 08 Apr 2013 16:27:54 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPS id bc1sm34716479eeb.11.2013.04.08.16.27.52
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 08 Apr 2013 16:27:53 -0700 (PDT)
Message-ID: <51635278.5040700@gmail.com>
Date: Tue, 09 Apr 2013 01:27:52 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 2/7] Initial support for ARMv7 architecture
References: <CAF7UmSxf2JAP9tGmCrbxii6953nXjGFswie=ybUUbUO1N+fN=A@mail.gmail.com>
In-Reply-To: <CAF7UmSxf2JAP9tGmCrbxii6953nXjGFswie=ybUUbUO1N+fN=A@mail.gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig8C0C48432D86C86451099FCD"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.83.43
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
X-List-Received-Date: Mon, 08 Apr 2013 23:27:59 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig8C0C48432D86C86451099FCD
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 24.03.2013 18:01, Leif Lindholm wrote:

> =20
> +  arm =3D grub-core/kern/arm/dl.c;
> +

Missed this one. It's wrong. All tools are exactly the same on all
platforms. The only thing that varies is tool availability but if the
tool is available on too platforms it has to do exactly the same thing.


--------------enig8C0C48432D86C86451099FCD
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlFjUngACgkQNak7dOguQgn2PAD/YdatRAzk7bofL11WKi7aObGT
gFHmnVA9zp56o6XrAGQBAKKiP+bt/nVUFCPDqu7dPXscbyOGwdkqHD4XIPRNyJlE
=Hnxb
-----END PGP SIGNATURE-----

--------------enig8C0C48432D86C86451099FCD--

