Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NzX4U-000508-Fr
	for mharc-grub-devel@gnu.org; Wed, 07 Apr 2010 11:21:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NzX4S-0004zL-OG
	for grub-devel@gnu.org; Wed, 07 Apr 2010 11:21:36 -0400
Received: from [140.186.70.92] (port=58551 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NzX4Q-0004xq-QG
	for grub-devel@gnu.org; Wed, 07 Apr 2010 11:21:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NzX4P-0004Fp-Gu
	for grub-devel@gnu.org; Wed, 07 Apr 2010 11:21:34 -0400
Received: from mail-bw0-f223.google.com ([209.85.218.223]:48200)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NzX4P-0004Fh-9C
	for grub-devel@gnu.org; Wed, 07 Apr 2010 11:21:33 -0400
Received: by bwz23 with SMTP id 23so986164bwz.26
	for <grub-devel@gnu.org>; Wed, 07 Apr 2010 08:21:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:cc:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=1X1oks9H8IU9qwErIDZm+6OmkrhKSJP2Ste9Sos50Ys=;
	b=nvIhuh3tVjVInppR7rkovR70vmP02WwCtHgVslsfI2vK1RgL3crJX3v3kcpblQl7lr
	UZI+TmxoZfn/AX3A/cOfXDFVtvauaKS/Gw/vYKEEeYLkmWSR2B0wZHV8tSgFL805M5GW
	mdvedp0T57GfrJii1DMNeXMDBke+njmuLQRYs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=VKWvxkB1zEDqrFFUKSidyuvP23BrYlioXRWnLkgh4G4BJaMfUwsZkZ/H8CqeAqcOlf
	W3BNoFWl5hNvx5Oh2EUb4dteRq8IZtBEsq+78eamO4JB5t/ZyvyGmS+Hjlb/T7a5Q7iK
	BZWDG7Hn2WIiKmhfjAreYN8pwuIBKyzYGdacw=
Received: by 10.204.6.25 with SMTP id 25mr9192004bkx.135.1270653691986;
	Wed, 07 Apr 2010 08:21:31 -0700 (PDT)
Received: from debian.bg45.phnet (149-144.203-62.cust.bluewin.ch
	[62.203.144.149])
	by mx.google.com with ESMTPS id 15sm7326583bwz.4.2010.04.07.08.21.30
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 07 Apr 2010 08:21:31 -0700 (PDT)
Message-ID: <4BBCA2F3.7020202@gmail.com>
Date: Wed, 07 Apr 2010 17:21:23 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <k2jfa1ffe461004060637i8d6470d6wff26eb40433de382@mail.gmail.com>
In-Reply-To: <k2jfa1ffe461004060637i8d6470d6wff26eb40433de382@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig7B9947C59041BC4FBED570AB"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: ubuntu-users@lists.ubuntu.com
Subject: Re: grub2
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
X-List-Received-Date: Wed, 07 Apr 2010 15:21:36 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig7B9947C59041BC4FBED570AB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

ed ramani wrote:
> Hi, I have a problem on my dual mode installation, win7 and ubuntu
> 9.10. When I hibernate in win 7 the pc, after a few hours, boots
> itself on automatically into the os selected. Is there a fix for this.
> I have the latest SW and bios installed.
>
This mailing list isn't a support ML. Please use help-grub or IRC
> Also, would it be possible, in a dual boot system, to use the win 7
> boot loader instead of the ubuntu or grub loader.
> -----------------------------------------------------------------------=
-
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig7B9947C59041BC4FBED570AB
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAku8ovkACgkQNak7dOguQgnNIwD/XU2si7vxz+Og6PpHlQlla8/n
CslR2dlKyPByrfPdoXoBAJyTQtAVyDNJzoQzCBtivp0YDGUibC/f6lCh2vcSgVog
=89im
-----END PGP SIGNATURE-----

--------------enig7B9947C59041BC4FBED570AB--


