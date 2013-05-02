Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UXsHs-00042s-J4
	for mharc-grub-devel@gnu.org; Thu, 02 May 2013 08:07:00 -0400
Received: from eggs.gnu.org ([208.118.235.92]:52606)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UXsHm-0003vS-2F
	for grub-devel@gnu.org; Thu, 02 May 2013 08:06:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UXsHk-0003uN-Pw
	for grub-devel@gnu.org; Thu, 02 May 2013 08:06:53 -0400
Received: from mail-ee0-f49.google.com ([74.125.83.49]:37237)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UXsHk-0003uB-JY
	for grub-devel@gnu.org; Thu, 02 May 2013 08:06:52 -0400
Received: by mail-ee0-f49.google.com with SMTP id c41so234424eek.22
	for <grub-devel@gnu.org>; Thu, 02 May 2013 05:06:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=yzVMKq0yTL9Ju2uyTyEbi0PmWhZH2GiQ0/EsQcfs1ec=;
	b=W+46U6kpiBGDnNxjWj2SGtpcrS4DuM0BjKv5WoBTuouW7glDtPCHUFITArsSnFzOiE
	7yktvwM+mGYMln5lcf3oT1BmkbIXMdnfAL4b3gG+vmeMRiXOTjCnGzT0WrvlQUYYoBKg
	zLTiTzoWHgBV8ZCsG/vPGkRynyE7ZObsE3qHyISw0jIyOOQnSS5VFAv/jh2WDhfIv4Vp
	dLqAW2JbOKucb0YJAJU4+VQYH5sEXcARvh92aJIi3f5YPdZXZE+vNplT+sLJf9XehPGr
	IyPffnpf9xhqaTE8WVzOMHMTMJOrRINLxyb5SwOvAJuXWlmpyznJ7HR4piEV43yMJ6P8
	LOyQ==
X-Received: by 10.15.26.6 with SMTP id m6mr19234472eeu.4.1367496411281;
	Thu, 02 May 2013 05:06:51 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPSA id bk42sm9350911eeb.3.2013.05.02.05.06.50
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 02 May 2013 05:06:50 -0700 (PDT)
Message-ID: <518256D0.40107@gmail.com>
Date: Thu, 02 May 2013 14:06:40 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] define rs_decoder.S and sm712_start.S as nodist header
	files
References: <1367495553-19655-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1367495553-19655-1-git-send-email-arvidjaar@gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig6DEEC86198A67E783A52025B"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.83.49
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
X-List-Received-Date: Thu, 02 May 2013 12:06:59 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig6DEEC86198A67E783A52025B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 02.05.2013 13:52, Andrey Borzenkov wrote:

> =20
> -boot/i386/pc/startup_raw.S: $(builddir)/rs_decoder.S
> -boot/mips/loongson/fwstart.S: $(builddir)/sm712_start.S
> -

Did you check that after your patch touching rs_decoder.h/sm712_start.h
or their respective dependencies triggers relevant rebuild?


--------------enig6DEEC86198A67E783A52025B
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlGCVtcACgkQNak7dOguQglahQD/ZCwDhyEE0HuDleIH2QWzYNb2
wj5mjywOuvWukBUPYkQBAIoqC1MBCHYzs1qxSmy8otCUSxY7QpCovbUQmYZMllk3
=NjzQ
-----END PGP SIGNATURE-----

--------------enig6DEEC86198A67E783A52025B--

