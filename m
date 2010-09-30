Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P1QMq-0001JM-9r
	for mharc-grub-devel@gnu.org; Thu, 30 Sep 2010 17:08:40 -0400
Received: from [140.186.70.92] (port=45279 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P1QMn-0001I4-TQ
	for grub-devel@gnu.org; Thu, 30 Sep 2010 17:08:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1P1QMm-00050W-Lg
	for grub-devel@gnu.org; Thu, 30 Sep 2010 17:08:37 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:49396)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1P1QMm-00050S-EB
	for grub-devel@gnu.org; Thu, 30 Sep 2010 17:08:36 -0400
Received: by bwz10 with SMTP id 10so2394804bwz.0
	for <grub-devel@gnu.org>; Thu, 30 Sep 2010 14:08:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=xoW7P4PYAFlbokvvv3Erqv+5O3RswKAIBTaDHZVtpPs=;
	b=a2IEdV/HCfwxFRLsb5rcDqTMXH4gcySbig8vrprfrrkudX/3UjjVRkGtZvGKhwo9pH
	lbeXCtgoZsTh3nfNJkb/J4s7KWfwt0SbPYZ/KK3HdHyMZiMAKH0uRpuVnUSomHvwvLw0
	FiIcUbrZxdFAYSBLECw95gJSK8w31F9EwNfRQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=Tk9pG26fB/NLnwCfQv8sRKuDM447DkYVg+B9xejJg9xXlcp81HRCV+qt7jZKi5VPZ9
	eJRerWGNo2JikFku1hBScDnGPLLMfNqzxrZ/BEAb0JY7MkSTlFF0v/6vNAAFghRqaJs/
	cB/7KWdju+0KVW7sooRM5f75YyUAA5zEcdg1k=
Received: by 10.204.73.13 with SMTP id o13mr3118146bkj.173.1285880915219;
	Thu, 30 Sep 2010 14:08:35 -0700 (PDT)
Received: from debian.bg45.phnet (gprs55.swisscom-mobile.ch [193.247.250.55])
	by mx.google.com with ESMTPS id 24sm333761bkr.19.2010.09.30.14.08.10
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 30 Sep 2010 14:08:11 -0700 (PDT)
Message-ID: <4CA4FC38.8000308@gmail.com>
Date: Thu, 30 Sep 2010 23:08:08 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <1285531907.4545.9.camel@pracovna>
In-Reply-To: <1285531907.4545.9.camel@pracovna>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigAF28E8277DFEFF1C495E93FE"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] USB Mass Storage CBI support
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
X-List-Received-Date: Thu, 30 Sep 2010 21:08:39 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigAF28E8277DFEFF1C495E93FE
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 09/26/2010 10:11 PM, Ale=C5=A1 Nesrsta wrote:
> +  grub_uint8_t cbicb[GRUB_USBMS_CBI_CMD_SIZE] =3D
> +    { 0x1d, 0x04, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff,
> +      0xff, 0xff
> +    };
>  =20
Could you deblob this?
Other that this it can be merged into experimental. Be sure to push
branches/cbi and then merge branches/cbi into experimental

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigAF28E8277DFEFF1C495E93FE
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkyk/DgACgkQNak7dOguQgne2QEAmL/B8h7bQ1Om2e70W6nt8iUh
XaUFQNI6MHiHbD4wd0EA/ieg4QoiEy3gIS2OjXx63hQCS4Xo96KwRh7d2JRNpo+O
=FCWO
-----END PGP SIGNATURE-----

--------------enigAF28E8277DFEFF1C495E93FE--

