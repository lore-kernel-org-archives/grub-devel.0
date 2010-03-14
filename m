Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nqny7-0006mR-H7
	for mharc-grub-devel@gnu.org; Sun, 14 Mar 2010 09:34:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nqny6-0006mM-BB
	for grub-devel@gnu.org; Sun, 14 Mar 2010 09:34:58 -0400
Received: from [140.186.70.92] (port=51452 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nqny4-0006mE-15
	for grub-devel@gnu.org; Sun, 14 Mar 2010 09:34:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Nqny2-0006Gg-Mj
	for grub-devel@gnu.org; Sun, 14 Mar 2010 09:34:55 -0400
Received: from mail-fx0-f227.google.com ([209.85.220.227]:34944)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Nqny2-0006Ga-I2
	for grub-devel@gnu.org; Sun, 14 Mar 2010 09:34:54 -0400
Received: by fxm27 with SMTP id 27so2705434fxm.8
	for <grub-devel@gnu.org>; Sun, 14 Mar 2010 06:34:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=2e1nFKkQcXisr4/TwXTJs8NweO4ykT4+ZKbZV2OUUDI=;
	b=Y9RtkPWjwrckd3TrNSroZwRc0mZ0iDZhza31se8HKOGS2EfPQRuvaHvUFUSOMd7dvS
	JyBdWPUUGPBoAVLw2Kzc5e6FiL86ozjCb+B4wilpOnWO6XhnhlOLxb0tLwjbEEPpuObm
	RCL5mjw6N40XmREm3zGGbjovf+dt88MjWtW10=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=aLB1FxYXzjVJ0plAm6Hyo90gB0DiHxbM0vH2eBwztJIMAdqpfrnkatR3KUL3dpvJ0V
	/iXKut/lb6RCsGbwSPP2+d9QE5g9xgWszak9vcqVxuuFU+g0VpoyWdev5LMakycndOmm
	bqiqlvsWLrtLY39QSumLdQpJiOeILf3a79b+A=
Received: by 10.223.60.142 with SMTP id p14mr4597455fah.47.1268573693318;
	Sun, 14 Mar 2010 06:34:53 -0700 (PDT)
Received: from debian.bg45.phnet (74.101.202.62.cust.bluewin.ch
	[62.202.101.74])
	by mx.google.com with ESMTPS id 1sm6050284fkt.11.2010.03.14.06.34.51
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 14 Mar 2010 06:34:51 -0700 (PDT)
Message-ID: <4B9CE5F2.7020603@gmail.com>
Date: Sun, 14 Mar 2010 14:34:42 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B88829B.7090201@gmx.de>
In-Reply-To: <4B88829B.7090201@gmx.de>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig35D4A6548E2474A4D2C31D81"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [patch] Bugs in the multiboot example kernel implementation
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 14 Mar 2010 13:34:58 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig35D4A6548E2474A4D2C31D81
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Soeren D. Schulze wrote:
> I think there are two bugs in the example implementation of the
> multiboot standard version 0.6.96.  Both concern the display of the
> memory map.
>
> First, the `multiboot_uint64_t' type does not seem to be working as
> expected. I always get 32-bit there.  I personally wouldn't use that
> type anyway, so I used two 32-bit variables in place.
>
>  =20
This bug was fixed for some time in trunk
> Second, the memory addresses *must* be zero-padded when chaining the
> output of two `itoa' calls this way, so I introduced the (non-standard)=

> '%X' specifier.
>  =20
Non-apropriate. I've just fixed it properly in bazaar. Thanks for reporti=
ng



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig35D4A6548E2474A4D2C31D81
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkuc5foACgkQNak7dOguQgnqKwD9Ep3hACdK5pVq6Z4XnyZ/skkj
ZuKNQL/qVmuKC8WD39MA/3ONAX9EAPG4/ks7oIEV8ptjmF13bdCP5kjGL/I6hZqm
=8WpZ
-----END PGP SIGNATURE-----

--------------enig35D4A6548E2474A4D2C31D81--


