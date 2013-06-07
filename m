Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UkzYX-0000Z7-SB
	for mharc-grub-devel@gnu.org; Fri, 07 Jun 2013 12:30:25 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51767)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UkzYT-0000Yq-Pd
	for grub-devel@gnu.org; Fri, 07 Jun 2013 12:30:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UkzYS-0005d8-1s
	for grub-devel@gnu.org; Fri, 07 Jun 2013 12:30:21 -0400
Received: from mail-ea0-x230.google.com ([2a00:1450:4013:c01::230]:51326)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UkzYR-0005cw-R5
	for grub-devel@gnu.org; Fri, 07 Jun 2013 12:30:19 -0400
Received: by mail-ea0-f176.google.com with SMTP id z15so764931ead.35
	for <grub-devel@gnu.org>; Fri, 07 Jun 2013 09:30:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=IEiTNzEju1xBHEcPfeIcvYlYH315D/hoBeJKGilBdBQ=;
	b=VY2BqCCig0dQkheqhBxxQsEb9lEAmEKS30AXc4V42/yBLYWOydCDR0TndliW21f+Ke
	hSYKkm1/HZSrqxLc3jQeJhJ/eYMd1Y3VIwqk/CPr5XFSd4ojslqrQzTPL+WGGfZIaxtK
	TKwUAj6WupvsTcvYc9v338NQh0AvVXZZYAgUXSsxQwDGa1H6Ao+ZPAwWrIDrDPkZEFxw
	K9oDOmTr3UW22q6IqfOFLduOH6c8IyZyQIDRYUtaIwhUbwDNDsMq702mVaOvMdEMfY/D
	2BFK1rITuq9Gy4npJi51FgJP4zmOiUcEKl1EA4GllCNzUnM3uPmPxg2i7bdtx5hlz74K
	vOoA==
X-Received: by 10.15.23.73 with SMTP id g49mr15314771eeu.8.1370622618292;
	Fri, 07 Jun 2013 09:30:18 -0700 (PDT)
Received: from ?IPv6:2001:67c:10ec:3e82:8000::1330?
	([2001:67c:10ec:3e82:8000::1330])
	by mx.google.com with ESMTPSA id n42sm9123090eeh.15.2013.06.07.09.30.17
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 07 Jun 2013 09:30:17 -0700 (PDT)
Message-ID: <51B20A95.8000403@gmail.com>
Date: Fri, 07 Jun 2013 18:30:13 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130518 Icedove/17.0.5
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: horizontal boot menu
References: <CADqfLFooogwvBOHUTv=p+Fcsw0WzjwoNX9eW9is_TeDwDbobQA@mail.gmail.com>
	<20130531144935.GP11182@csclub.uwaterloo.ca>
	<CADqfLFpDDPcfGeNtf=ThCksiM5iFf=1CYAd4wMj3+313g+Za6w@mail.gmail.com>
	<BLU173-W4506A98A41140E5BAB26E1FD930@phx.gbl>
	<CADqfLFrrcrXfy77PmoV3xD0mb2f9=dJfaiuWq+3GRFD=pbCakQ@mail.gmail.com>
In-Reply-To: <CADqfLFrrcrXfy77PmoV3xD0mb2f9=dJfaiuWq+3GRFD=pbCakQ@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2OVQOBEQUJKTETVENMDUQ"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::230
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
X-List-Received-Date: Fri, 07 Jun 2013 16:30:25 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2OVQOBEQUJKTETVENMDUQ
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07.06.2013 09:06, kiran ps wrote:
> how to apply these paches
>=20
Keep in mind that there are problems with those patches which prevented
them to land into trunk in te first place and that using them is
completely unsupported.
>=20
>=20
> On 2 June 2013 02:52, Gerard Butler <legendary_bibo@hotmail.com
> <mailto:legendary_bibo@hotmail.com>> wrote:
>=20
>     Here's the link
>     http://lists.gnu.org/archive/html/grub-devel/2011-04/msg00083.html
>=20
>     -------------------------------------------------------------------=
-----
>     Date: Fri, 31 May 2013 23:12:59 +0530
>     Subject: Re: horizontal boot menu
>     From: pskirann@gmail.com <mailto:pskirann@gmail.com>
>     To: grub-devel@gnu.org <mailto:grub-devel@gnu.org>
>=20
>     can someone post the patches
>=20
>=20
>=20
>     On 31 May 2013 20:19, Lennart Sorensen <lsorense@csclub.uwaterloo.c=
a
>     <mailto:lsorense@csclub.uwaterloo.ca>> wrote:
>=20
>         On Fri, May 31, 2013 at 12:32:56PM +0530, kiran ps wrote:
>         > is there any way to make horizontal boot menu
>=20
>         I remember someone working on it in the past with some patches
>         suggested,
>         but I don't think they were ever sufficiently done to get accep=
ted.
>=20
>         --
>         Len Sorensen
>=20
>         _______________________________________________
>         Grub-devel mailing list
>         Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>         https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
>=20
>=20
>     _______________________________________________ Grub-devel mailing
>     list Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>     https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
>     _______________________________________________
>     Grub-devel mailing list
>     Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>     https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2OVQOBEQUJKTETVENMDUQ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlGyCpUACgkQNak7dOguQglcJQEAi2s6RLvvj8sI0XgMczVtE6De
GwM38VQpjIf0G26muGgBAJ0M5xf950dmC6xZq3Wqd+zlusWHtQ3Qsga7G4JYHQEg
=fg/Y
-----END PGP SIGNATURE-----

------enig2OVQOBEQUJKTETVENMDUQ--

