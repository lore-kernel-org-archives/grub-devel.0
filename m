Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ObhFQ-0004eF-VI
	for mharc-grub-devel@gnu.org; Wed, 21 Jul 2010 17:54:41 -0400
Received: from [140.186.70.92] (port=34339 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ObhFN-0004cP-QP
	for grub-devel@gnu.org; Wed, 21 Jul 2010 17:54:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1ObhFM-00045j-Bn
	for grub-devel@gnu.org; Wed, 21 Jul 2010 17:54:37 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:59017)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1ObhFM-00044v-6D
	for grub-devel@gnu.org; Wed, 21 Jul 2010 17:54:36 -0400
Received: by fxm20 with SMTP id 20so4392016fxm.0
	for <grub-devel@gnu.org>; Wed, 21 Jul 2010 14:54:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=VIfrDBEAfRiVDPwrRvYCITCiyZN9b8/x6AnHpDvbLJo=;
	b=rlxQXdeLX5Lmr8OCWGbKRicEStz/38MGJZqPXB0GbYjGbXWuRjOXQZ0wDeAAZxv/br
	mwgBZD9kU5w/Momcw/rzK9XydhS6JLgN/c5bp39hJkuJVwb/Fe79aN3XpMGbjEAGVPBl
	gUyDHxkEsH93d250mJswMvKg2mykVenrwgxNg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=jhNFLEcDfiPUb5pJ/rZJcf9Qx56etaXxTMO+RTqF0fvy9H6XJYd2Xv6MVwOjX/LibQ
	YygAiRBDT0VlTirUs7fx2ewWGmQvvyukZMKHQKjIFe+e40PvMxJTEY0mwUyYsScNIlXF
	P6VH7ATUKUbV8cXixizxRVGjBss3K/iTRWKFA=
Received: by 10.223.121.133 with SMTP id h5mr973420far.74.1279749273617;
	Wed, 21 Jul 2010 14:54:33 -0700 (PDT)
Received: from debian.bg45.phnet (vpn-global-dhcp2-123.ethz.ch
	[129.132.209.123])
	by mx.google.com with ESMTPS id r10sm3047363faq.29.2010.07.21.14.53.27
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 21 Jul 2010 14:54:32 -0700 (PDT)
Message-ID: <4C476C56.3070106@gmail.com>
Date: Wed, 21 Jul 2010 23:53:26 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.10) Gecko/20100620 Icedove/3.0.5
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <AANLkTikXMUh6OP2g_r2Ah_KCfTVuU3S6XwvZ7YA6nGWX@mail.gmail.com>
In-Reply-To: <AANLkTikXMUh6OP2g_r2Ah_KCfTVuU3S6XwvZ7YA6nGWX@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig30ADC2A809959D6F0E22CF67"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: ZFS on Debian GNU/kFreeBSD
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
X-List-Received-Date: Wed, 21 Jul 2010 21:54:39 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig30ADC2A809959D6F0E22CF67
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07/21/2010 01:22 PM, Tuco wrote:
> Hello
>
> I've been doing some experiments with ZFS on Debian GNU/kFreeBSD. My
> goal is to setup ZFS as root filesystem. I setup the ZFS tools in
> Debian with some tricks (my blog has detail about them:
> http://tucobsd.blogspot.com/2010/07/how-to-enable-zfs-on-debian-gnukfre=
ebsd.html),
> but when trying to install GRUB in a ZFS filesystem I run into
> trouble:
>
> /usr/sbin/grub-probe: error: cannot find a device for /boot/grub (is
> /dev mounted?).
>
> I checked the command run by grub-install; in a normal (UFS) system
> this command prints /dev/ad0s2.
>
> Is this a known problem? Should I investigate? Can you give some guidel=
ine?
>
>  =20
Yes it is. ZFS is in separate repo and isn't added to grub_probe source
so it doesn't work in grub-probe.
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig30ADC2A809959D6F0E22CF67
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkxHbFYACgkQNak7dOguQgmbXAD+I8UrMaEmXVO6nK3gOGEjGO9X
D/pRi+gEMTaQ/bnhlT8A/j0YV2lTHbU8V7pC18c67Hu/2T6JGcssP9Tv50KtnXy8
=9wlj
-----END PGP SIGNATURE-----

--------------enig30ADC2A809959D6F0E22CF67--

