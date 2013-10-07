Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VTDjC-0007tt-Ai
	for mharc-grub-devel@gnu.org; Mon, 07 Oct 2013 12:32:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37647)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VTDj4-0007sa-8y
	for grub-devel@gnu.org; Mon, 07 Oct 2013 12:32:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VTDiy-00034F-PK
	for grub-devel@gnu.org; Mon, 07 Oct 2013 12:32:06 -0400
Received: from mail-ea0-x229.google.com ([2a00:1450:4013:c01::229]:49747)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VTDiy-00033t-J8
	for grub-devel@gnu.org; Mon, 07 Oct 2013 12:32:00 -0400
Received: by mail-ea0-f169.google.com with SMTP id k11so3402957eaj.0
	for <grub-devel@gnu.org>; Mon, 07 Oct 2013 09:31:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=Oh4NpzEsB5J8bwXTukhwdi9laU7ChvslgK0e2vwBx9E=;
	b=XcBr7rZPRtBw/bHBPnJd0A3WjDshgjOwfPwBqdvh257r1tMVU8j3HC89eL+F7gMV4E
	MOKJ2fSDaKV0i8bl+lsp/fxO7vbVbcHigOgjjR6nOU6CLE2m2tgJet9nrSOdgBH56Ygz
	B7vehWJXAZklhkI0zxXx3G7PzESiSgOJ/Nn01hNWHCdggV/p7SkQWi0wepf8aPZjvNxo
	VkwEPgsmuE1SgN+NH1GjzzVghBm4flQR+eQUcDqGq69jVnTbbA5D7DpHIHof8zf4rFRt
	kXjcYFgNWRQm1dni/IEei+WmzXSirpsH+A3Tog8foaX7+Jy2Y4r8wHLVXJeN1KC5uD1F
	/XzA==
X-Received: by 10.15.90.132 with SMTP id q4mr332097eez.98.1381163519155;
	Mon, 07 Oct 2013 09:31:59 -0700 (PDT)
Received: from [192.168.1.113] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id a1sm65228820eem.1.1969.12.31.16.00.00
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 07 Oct 2013 09:31:58 -0700 (PDT)
Message-ID: <5252E1FD.6030505@gmail.com>
Date: Mon, 07 Oct 2013 18:31:57 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130821 Icedove/17.0.8
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFT] Rewrite timer on arm efi and remove leftover in startup code
References: <524DF3DD.9030208@gmail.com>
	<20131007113008.GE1557@rocoto.smurfnet.nu>
In-Reply-To: <20131007113008.GE1557@rocoto.smurfnet.nu>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2BAAKTCKNBWEWTRMDHWVP"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::229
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
X-List-Received-Date: Mon, 07 Oct 2013 16:32:12 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2BAAKTCKNBWEWTRMDHWVP
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07.10.2013 13:30, Leif Lindholm wrote:
> On Fri, Oct 04, 2013 at 12:46:53AM +0200, Vladimir '=CF=86-coder/phcode=
r' Serbinenko wrote:
>> Current timer code for ARM EFI is horror. Can anyone test this?
>=20
> I can verify that this works on my Versatile Express TC2 platform,
> with no noticeable performance degradation (and it does increment).
>=20
> However, could this be moved to kern/efi/init.c?
> I will need the same function for the 64-bit ARM port (which I
> intend to post a first version of later this week).
Moving it to kern/efi/init.c would be counterproductive as only arm uses
it. On the other hand it's fine to include 32-bit ARM files in 64-bit
port. We do the same between x86_64-efi and i386-efi.
E.g.
  x86_64_efi =3D kern/i386/efi/init.c;

>=20
> Hmm - trunk does not however seem to be able to successfully boot a
> Linux kernel on ARM/UEFI currently. I will look into that.
>=20
> /
>     Leif
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2BAAKTCKNBWEWTRMDHWVP
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.14 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJS4f0ACgkQNak7dOguQgk8FQEAgf+bm/Nfy02+wG9zAz9MMyZz
PlbWDJA+aRHoF5zTKmoA/j+gpCfF3MWEKqlR/F98AMZm9R8ow08HwSFTdoNN9jh1
=pwWI
-----END PGP SIGNATURE-----

------enig2BAAKTCKNBWEWTRMDHWVP--

