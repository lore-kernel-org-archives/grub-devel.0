Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VaZ3W-0004Yv-7q
	for mharc-grub-devel@gnu.org; Sun, 27 Oct 2013 18:43:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53439)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VaZ3M-0004Xs-PO
	for grub-devel@gnu.org; Sun, 27 Oct 2013 18:43:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VaZ3E-0006Vm-DI
	for grub-devel@gnu.org; Sun, 27 Oct 2013 18:43:24 -0400
Received: from mail-ee0-x22b.google.com ([2a00:1450:4013:c00::22b]:41547)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VaZ3E-0006Vi-5o
	for grub-devel@gnu.org; Sun, 27 Oct 2013 18:43:16 -0400
Received: by mail-ee0-f43.google.com with SMTP id b47so1567772eek.2
	for <grub-devel@gnu.org>; Sun, 27 Oct 2013 15:43:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=KqfCGJaPytrcoumgJ1UzuWh3kwAl4KS9ubL/rxOKwLY=;
	b=Chux1WVuodlohn6V5+Bzpy9BMYsu1AKVO74dcTNJcLQAFBwQ7myUs2MoK2nrPsnb3d
	JAkVlPcFnQ8I/bWDKVlNEUxZcNZrXhs5zzotx66WIGz1iEpyUlGntRuwpHo7Jp/3MLFw
	scOV8NAx/izxR8oxxB4U5TI+V6qDimg6wYeldo/7jH8v6zX1ywaZNq9+A1YTgbc+/iAU
	ExUgwpjWm+NLEtRO6UDl6cbxGT/fRnKPNV+AEjw19K0lv9Xi/QRvPfaU0KiRrk9TPh/P
	wbj89FMKwaWGWFSYmj59swRXEHSQVGgciiukgsMpLJHbgBJYphR6rJ2tvVC1FvSbLhEP
	/bVw==
X-Received: by 10.14.103.69 with SMTP id e45mr785520eeg.51.1382913795260;
	Sun, 27 Oct 2013 15:43:15 -0700 (PDT)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id w6sm49411606eeo.12.2013.10.27.15.43.14
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 27 Oct 2013 15:43:14 -0700 (PDT)
Message-ID: <526D9702.4060403@gmail.com>
Date: Sun, 27 Oct 2013 23:43:14 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>	<51EB078D.3070303@volny.cz>	<CALUrRGeeL2VCjZW+oPBjA3KKzoBHp2LKNpm55rxOU-y2tfDG4Q@mail.gmail.com>	<51EBFE3F.2020509@volny.cz>	<CALUrRGfOaz=kOjmshpWqr3PJwFcrB5aB37Ewa426RtbsgjrOgw@mail.gmail.com>	<754db81ef5b348866aa9285809d3889d@mail.volny.cz>	<51F2960A.6030805@volny.cz>	<CALUrRGfQ4LEuSRGmotvT6odFwy7nh+WkDXjSDzFmPEtqJWjYJA@mail.gmail.com>	<51F2AE5E.5070700@gmail.com>	<CALUrRGchN_chd5L_A0BVHyZ7e3LJ0gv7tqry0q8yFeKffZVyDQ@mail.gmail.com>	<51F522F1.1030507@volny.cz>
	<51F524DE.4040903@volny.cz>	<CALUrRGeS7zMGhz6A_SRrv0YLo5gvwoaPZngoKGn69Puu5a6kbw@mail.gmail.com>	<5238AD0C.60608@gmail.com>	<CALUrRGeduz4CEZmCq-oQRVp=u+6uRNP2UqZOQuVjxLe0FKWG=A@mail.gmail.com>	<CALUrRGeXHE7pCAtdEc0vR1KD0DLR2b_yfbKhFLF3DBuD4tRJ3g@mail.gmail.com>	<526D5531.7030601@gmail.com>
	<CALUrRGcXHm+S9cFxGc+kUYYZaKEobJBWjCVAEB_S-KfntS6vLw@mail.gmail.com>
	<526D7190.2090305@volny.cz>
In-Reply-To: <526D7190.2090305@volny.cz>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2WAUGDUAJUXLVFMUEVCPB"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22b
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
X-List-Received-Date: Sun, 27 Oct 2013 22:43:33 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2WAUGDUAJUXLVFMUEVCPB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 27.10.2013 21:03, Ale=C5=A1 Nesrsta wrote:
>=20
>=20
> 2.
> I don't see loading of OHCI module in debug output !
> Do you really have this module included in your image?
I have to second this: OHCI module if loaded and there is at least one
PCI device available it will show "pciid =3D %x" message.
Can you modify grub_real_dprintf in misc.c to:
if (!debug)
  debug =3D "all";

So we can be sure that the message wasn't simply lost due to late
setting of debug variable.
Did I already give you my image to try out?


------enig2WAUGDUAJUXLVFMUEVCPB
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJtlwIACgkQNak7dOguQglywgD5AXh42HloaMCwl3Mc32SXTq7p
mZoOgYj8jsp3rzmNW7wA/iqfAs4/VoAmTI7mz0ZE7DJ1iMCLwX1c9AOwSfBoIYkr
=QbnU
-----END PGP SIGNATURE-----

------enig2WAUGDUAJUXLVFMUEVCPB--

