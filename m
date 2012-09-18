Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TE2lP-0008GX-Mg
	for mharc-grub-devel@gnu.org; Tue, 18 Sep 2012 14:43:15 -0400
Received: from eggs.gnu.org ([208.118.235.92]:54678)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TE2lN-0008GQ-5W
	for grub-devel@gnu.org; Tue, 18 Sep 2012 14:43:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TE2lM-0000fy-1L
	for grub-devel@gnu.org; Tue, 18 Sep 2012 14:43:13 -0400
Received: from mail-wg0-f49.google.com ([74.125.82.49]:57236)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TE2lL-0000eX-RA
	for grub-devel@gnu.org; Tue, 18 Sep 2012 14:43:11 -0400
Received: by wgbdt14 with SMTP id dt14so94943wgb.30
	for <grub-devel@gnu.org>; Tue, 18 Sep 2012 11:43:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=NiBj2CJmUnszKrLrYiObyY6KO8Qlilf/OAcZD5mMxR0=;
	b=TeQ9A5oV58d0BKD3Jp694dPf1ZwnPeGiFH/SKVB/kl+NiGYBcY7KqWQeMGPft6xNBs
	mh2zCAiPL9wl9nEvNAKe6AVRazNXDJ6o3Z2JiCc98uJ6IafWCbaM/u6f5RwWKomV4SN9
	Bg2IvLKEI4PUhJpSV9k3PQooK4RJwM0BHynMKWpMq/gP/OXxOeVzuaS9H8FehUBfo8tY
	NSeQmdAcdL7eemtj2oxoo0g1ZnlFgCaROmJck7W4AxZuGVVQDOcqYwu0myWxGKMP8Bfo
	aEelsScjOm6aSQo9LgakhAb3ulARwgxgI33XfKmYh088BYjpuSofOqZBD++ez8aS8gfA
	MeTQ==
Received: by 10.216.144.71 with SMTP id m49mr405148wej.23.1347993790922;
	Tue, 18 Sep 2012 11:43:10 -0700 (PDT)
Received: from debian.x201.phnet (27-234.197-178.cust.bluewin.ch.
	[178.197.234.27])
	by mx.google.com with ESMTPS id k20sm23951610wiv.11.2012.09.18.11.43.08
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 18 Sep 2012 11:43:10 -0700 (PDT)
Message-ID: <5058C0AC.1060407@gmail.com>
Date: Tue, 18 Sep 2012 20:42:52 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.6esrpre) Gecko/20120817 Icedove/10.0.6
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Allow user to choose between path or fs-label instead
	of UUID
References: <505604DF.305@catcity.dyndns.org> <50560EFC.6080005@gmail.com>
	<50563BC8.3060004@catcity.dyndns.org> <505836C4.1040103@gmail.com>
	<5058BCD7.60109@catcity.dyndns.org>
In-Reply-To: <5058BCD7.60109@catcity.dyndns.org>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF2ABEB58A22F24A255C9BCF1"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Tue, 18 Sep 2012 18:43:14 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF2ABEB58A22F24A255C9BCF1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 18.09.2012 20:26, Pete Appleton wrote:

>     GRUB_DEVICE_IDENTIFICATION renamed to LINUX_DEVICE_IDENTIFICATION
>     GRUB_DEVICE_LABEL renamed to LINUX_DEVICE_LABEL as also Linux speci=
fic
>     GRUB_DEVICE_BOOT_LABEL removed completely as unused (was added
> purely for symmetry)
>     if statements replaced by case

Linux-specific vars aren't exempted from the need to be in GRUB_* namespa=
ce.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enigF2ABEB58A22F24A255C9BCF1
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlBYwLIACgkQNak7dOguQgn3RwD+IuFmVkCPHSq7rMYus4N2wDKd
w1+BTPkdUx05zqvvgxcBAI/bQ7O4tvugPSpUSvGk29DHO8op86G4QdNtuLqaVZVW
=DLQ5
-----END PGP SIGNATURE-----

--------------enigF2ABEB58A22F24A255C9BCF1--

