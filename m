Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OLiuJ-0001UU-Nw
	for mharc-grub-devel@gnu.org; Mon, 07 Jun 2010 16:26:51 -0400
Received: from [140.186.70.92] (port=49764 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OLiuG-0001UL-OT
	for grub-devel@gnu.org; Mon, 07 Jun 2010 16:26:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OLiuF-0002AD-Ts
	for grub-devel@gnu.org; Mon, 07 Jun 2010 16:26:48 -0400
Received: from mail-ew0-f214.google.com ([209.85.219.214]:51881)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OLiuF-00029K-Pg
	for grub-devel@gnu.org; Mon, 07 Jun 2010 16:26:47 -0400
Received: by ewy6 with SMTP id 6so2481219ewy.32
	for <grub-devel@gnu.org>; Mon, 07 Jun 2010 13:26:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=29bXGlHkONTsWgdm7nVHUJ0PhL7Cttng4thFYOY45HU=;
	b=Df59wSgljZurdOxsJDRGo/5IcL9u5vix5sevUgJQRPAVRYZSUcGghHOUfuGzIFLd8U
	4FFwcnrQDCL4+IdwJf9qaDFkRJAvJlC9ANbLHlqDM4TcAHjREweKTIB6AM1J95RienSo
	QNtIcUHJ3vGWkDgnH19Uw8s3WY9i9bFpqruFE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=bGr4fXv7lD3kuoHehkyvq1TMuxtpBEw3USMvHzYDsTdAkin4qM5wEjv9wcFa7/NovW
	hRyjctGupHQIPZmM3eVEWB4Xycn87LzjqXXHu49jwXOPVaS5uNnhWH+YQL9WF+wIwDWQ
	vWRouXHVGtDjJgp9QppQOVFAdSJ8995fYy33E=
Received: by 10.213.32.197 with SMTP id e5mr1148769ebd.92.1275942406859;
	Mon, 07 Jun 2010 13:26:46 -0700 (PDT)
Received: from debian.bg45.phnet (gprs27.swisscom-mobile.ch [193.247.250.27])
	by mx.google.com with ESMTPS id 14sm2903839ewy.6.2010.06.07.13.26.43
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 07 Jun 2010 13:26:45 -0700 (PDT)
Message-ID: <4C0D5600.20003@gmail.com>
Date: Mon, 07 Jun 2010 22:26:40 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100515 Icedove/3.0.4
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <AANLkTimOJ9HoDUATUt6c4ItqeWqrqOjHxSHLCfjWaLkK@mail.gmail.com>
In-Reply-To: <AANLkTimOJ9HoDUATUt6c4ItqeWqrqOjHxSHLCfjWaLkK@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF90473C44B39050CBB662F83"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Vendor power-on button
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
X-List-Received-Date: Mon, 07 Jun 2010 20:26:50 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF90473C44B39050CBB662F83
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06/07/2010 02:15 AM, Henrique Ferreiro wrote:
> Hi!
>
> I have an Asus EeePC 1005PE. If I did it correctly the address would
> be 84:1. I am attaching the two files so you can check.
>
It looks correct. Did you try using GRUB_DEFAULT_BUTTON ?
> Regards,
>
> Henrique.
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigF90473C44B39050CBB662F83
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkwNVgAACgkQNak7dOguQgmVSwD9HyL423PyarO2nKgDmu0iSBwm
jdZXy8MCA4uirasqigMBAK/Xq57zPDiOrA9zdNkBPdZbl9Ek2vno3pl2+wlfC/xW
=oKVB
-----END PGP SIGNATURE-----

--------------enigF90473C44B39050CBB662F83--

