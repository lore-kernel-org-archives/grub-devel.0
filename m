Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OYbVG-0001Iu-99
	for mharc-grub-devel@gnu.org; Tue, 13 Jul 2010 05:10:14 -0400
Received: from [140.186.70.92] (port=51146 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OYbV9-0001FP-3t
	for grub-devel@gnu.org; Tue, 13 Jul 2010 05:10:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OYbV4-0007kL-Ev
	for grub-devel@gnu.org; Tue, 13 Jul 2010 05:10:06 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:54579)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OYbV4-0007k1-AM
	for grub-devel@gnu.org; Tue, 13 Jul 2010 05:10:02 -0400
Received: by bwz9 with SMTP id 9so3753386bwz.0
	for <grub-devel@gnu.org>; Tue, 13 Jul 2010 02:10:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=5Uwg8aPjF580IsMBtVle4OSxqawffo6Re8twzwhUt2s=;
	b=hmhrk+Gyd9ra8s30UXiqyiA3hVST9MHix/wjHsR5yix/FvsWIz++Dyt1sAQk5y5Pg+
	st4PmDhxPyj/2xAlGWUIBOc2nx8iH4i585MNMSepsBnt5zqA+zNgG7YIcbAcrU54Iys+
	Z5Tpf9CgXDNb4ThY5pF2METSBILpTrrU5wgSI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=IE19j+kvTGt5ZWerkf/FhRC1n/V8OAOsayvFhIXm8xVtEaDOcgB05Wd6ryKenM0atV
	hgG9LLiCC+R0SntjRE8JkOlxAIA0Z+0/KpZ3BzMC+5pacKfeTDiByyPdpNGtGamhHDHw
	c9MiPNT5WamjazLtQX89Ovrj3dujm5J1kEYYY=
Received: by 10.204.118.3 with SMTP id t3mr11809125bkq.163.1279012201618;
	Tue, 13 Jul 2010 02:10:01 -0700 (PDT)
Received: from debian.bg45.phnet (vpn-global-dhcp3-158.ethz.ch
	[129.132.210.158])
	by mx.google.com with ESMTPS id 24sm22796863bkr.19.2010.07.13.02.10.00
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 13 Jul 2010 02:10:00 -0700 (PDT)
Message-ID: <4C3C2D67.6040808@gmail.com>
Date: Tue, 13 Jul 2010 11:09:59 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.10) Gecko/20100620 Icedove/3.0.5
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <1279002817.3614.13.camel@hp.my.own.domain>
In-Reply-To: <1279002817.3614.13.camel@hp.my.own.domain>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigCBFDE17D482A0F9407F830C4"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: What do you need from the Hurd for your day-to-day tasks?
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
X-List-Received-Date: Tue, 13 Jul 2010 09:10:10 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigCBFDE17D482A0F9407F830C4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07/13/2010 08:33 AM, Svante Signell wrote:
> Sorry for chiming in here, maybe this is a shot in the dark. Grub has
> made some progress with USB interfaces by Ales Nesrsta, see e.g.
> http://lists.gnu.org/archive/html/grub-devel/2010-07/msg00079.html
>
> Can this (GNU) work be reusable for Hurd?
>
>  =20
GRUB USB stack isn't meant for a complete OS. It works in polling mode
which has only minimal impact in bootloader but will stall the CPU in a
real kernel.
Licensing can be another problem: I don't know if Hurd has already made
it to GPLv3+. If the subsystem is useful technically we can look into it
but a priori it's not a good place to copy from
> Svante Signell
> GNU and Hurd supporter
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigCBFDE17D482A0F9407F830C4
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkw8LWcACgkQNak7dOguQglHiwD9FVDqXhfBxBNHbHz6aqhCACMB
al+PdvbDvzcPYXvj5PkA+gMprVWMzuzB1gjXr82n4SGSoc2iE+RnW55xxkEGihlv
=eSVF
-----END PGP SIGNATURE-----

--------------enigCBFDE17D482A0F9407F830C4--

