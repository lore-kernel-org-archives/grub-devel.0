Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OGCQ6-0004oz-FA
	for mharc-grub-devel@gnu.org; Sun, 23 May 2010 10:44:50 -0400
Received: from [140.186.70.92] (port=40452 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OGCQ2-0004nP-86
	for grub-devel@gnu.org; Sun, 23 May 2010 10:44:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OGCQ0-0002I1-K3
	for grub-devel@gnu.org; Sun, 23 May 2010 10:44:46 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:41656)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OGCQ0-0002Hc-FK
	for grub-devel@gnu.org; Sun, 23 May 2010 10:44:44 -0400
Received: by bwz2 with SMTP id 2so624670bwz.0
	for <grub-devel@gnu.org>; Sun, 23 May 2010 07:44:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=QQGfTXuPEb20ceIyTGo7G3fA+w/iGhnnA+jndvsRlvo=;
	b=Xn1vqLqfcdAm2ez70HdhsJKHMW2RNXflBklH0e7saoaWMarhqpjkuoIyij6zsZt2g5
	isZObp+YrHj2GG+BBaBerL8LwYf2ed0WMLztPQ9vP4YMqCm+jDTmCYCumx+NbQLvvY9H
	D/frdrNBBbByMWGX8nRIP1x9Qsr385sXuEFj8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=VTJ9ceFvzDiI2uCSEVFav5NO2262PekDhkC6L8z57JTidGdbYAHu30u2KDPkSN+Ip2
	QbiFqKeDjfSi0KvPwTw1yp9/MEl3ytzYtEUTaKhli3QFKLzxSugkPTqnATAZJLwCTCnU
	Ig6M+uB/ltJT4JL08RnMe8xJXZB5Yt2WHB0tE=
Received: by 10.204.5.130 with SMTP id 2mr1459692bkv.189.1274625881942;
	Sun, 23 May 2010 07:44:41 -0700 (PDT)
Received: from debian.bg45.phnet (236-8.203-62.cust.bluewin.ch [62.203.8.236])
	by mx.google.com with ESMTPS id
	a11sm14515154bkc.15.2010.05.23.07.44.40
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 23 May 2010 07:44:41 -0700 (PDT)
Message-ID: <4BF93F58.3080307@gmail.com>
Date: Sun, 23 May 2010 16:44:40 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <1268605383.2839.26.camel@homenes1>
	<4BB657BB.60801@gmail.com>	<1270669741.2732.129.camel@homenes1>
	<4BBCED68.3080900@gmail.com>	<1270762038.2730.37.camel@homenes1>
	<4BC892C3.3090507@gmail.com>	<1271794445.4221.93.camel@pracovna>	<1274485618.18038.56.camel@pracovna>
	<4BF86523.4090509@gmail.com> <1274610426.5231.67.camel@pracovna>
In-Reply-To: <1274610426.5231.67.camel@pracovna>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig658A67C79070F7B8E988735B"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [Patch] [bug #26237] multiple problems with usb devices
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
X-List-Received-Date: Sun, 23 May 2010 14:44:49 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig658A67C79070F7B8E988735B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


Ale=C5=A1 Nesrsta wrote:
> I will look into yeeloongfw branch, I got Bazaar working yesterday
> evening only... I agree with You, first should be solved known problems=

> on simple base.
> Unfortunately, I probably cannot help You as I don't have GEODE or
> Yeeloong... I can hope only that my corrections would help You or
> inspire You in some other ways.
> For me were very "disgusting", unexpected and hard to find problems wit=
h
> short max. packet size on control pipe and problem with toggling bulk
> transfers when EP have numbers 0x01 and 0x81.
>
>  =20
Forgot to mention: on Yeeloong the value you write into  registers
expecting the memory address is not the same as the value of the pointer
so simple cast won't work. You need to use dma32_alloc, dma_get_virt and
dma_get_phys functions.
And no need to capitalise "you" when it refers to me.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig658A67C79070F7B8E988735B
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkv5P1gACgkQNak7dOguQgkg8QD8CbZIwFBCmEGqh7TPYtpMaZA/
9Wic78Pm7OUL5jszVJABAJdMRbv/DfSKllBKqmmdUG5t8lqHpEo7MwN2XpBPjK8f
=Xw6j
-----END PGP SIGNATURE-----

--------------enig658A67C79070F7B8E988735B--

