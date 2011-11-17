Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RQyyo-0004o8-Q0
	for mharc-grub-devel@gnu.org; Thu, 17 Nov 2011 05:14:02 -0500
Received: from eggs.gnu.org ([140.186.70.92]:56875)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RQyyj-0004nk-0A
	for grub-devel@gnu.org; Thu, 17 Nov 2011 05:14:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RQyyd-0002kz-6l
	for grub-devel@gnu.org; Thu, 17 Nov 2011 05:13:56 -0500
Received: from mail-ww0-f49.google.com ([74.125.82.49]:44459)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RQyyd-0002km-2E
	for grub-devel@gnu.org; Thu, 17 Nov 2011 05:13:51 -0500
Received: by wwe32 with SMTP id 32so2004513wwe.30
	for <grub-devel@gnu.org>; Thu, 17 Nov 2011 02:13:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=eYL0oVmPGBFb9JVq3GqaJ9eAlW2+BG/04Qd4uH1IJ6g=;
	b=Btb+McJzf+6JlytSn6Uwc9RfNqfM9weBtZqebpg8ihX/6mqGDr8lmK9ArtxVH/mJUJ
	3VoQrJVYuBEUBS7HYcHzlf2z8cq3dF+FRunOhUeSlWkiewqQHAyhrV0rAsbaPoAegDp0
	+/u/30QR3hWT8RUeecjJp2EBU5R4H9E8Pcy9Q=
Received: by 10.216.55.204 with SMTP id k54mr1252339wec.51.1321524830078;
	Thu, 17 Nov 2011 02:13:50 -0800 (PST)
Received: from debian.x201.phnet (public-docking-hg-2-039.ethz.ch.
	[129.132.247.39])
	by mx.google.com with ESMTPS id fi11sm36164962wbb.9.2011.11.17.02.13.48
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 17 Nov 2011 02:13:48 -0800 (PST)
Message-ID: <4EC4DE5B.4000405@gmail.com>
Date: Thu, 17 Nov 2011 11:13:47 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.23) Gecko/20111010 Iceowl/1.0b2 Icedove/3.1.15
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: boot/i386/pc/startup_raw.S:115: Error: attempt to move
	.org	backwards
References: <CAAJw_Zuq-2J1H8FoFsKQm2DhX-s2eq-pYuoJxoOCecxmJs_Tgg@mail.gmail.com>	<4EC14160.5020404@gmail.com>	<CAAJw_ZsFcae4rATuK4oMNV7bJzVfAQd5_gJw1t7tXhR59S-zzQ@mail.gmail.com>	<4EC458D4.2090602@gmail.com>
	<CAAJw_ZucPUZA-r4uD7TzWSYzQhZfDTQ20JRReZVJP=jMf2keTA@mail.gmail.com>
In-Reply-To: <CAAJw_ZucPUZA-r4uD7TzWSYzQhZfDTQ20JRReZVJP=jMf2keTA@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig70CA9055A20B0C9535A177D8"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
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
X-List-Received-Date: Thu, 17 Nov 2011 10:14:01 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig70CA9055A20B0C9535A177D8
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 17.11.2011 06:23, Jeff Chua wrote:
> 2011/11/17 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.co=
m>:
>> Make sure that you don't try to use old grub-setup with new images or
>> vice-versa.
> It's a full install. "make" followed by "make install".
>
Your lzma_decompress.image is fine (as in: I added it into my build
system and then resulting grub-mkrescue image still works fine. I will
need your diskboot.img, boot.img lzma_decompress.img, core.img and
kernel.img.
> > Also another possible trouble is gcc adding unexpected
>> sections. Can you submit your lzma_decompress.image?
> Attached.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig70CA9055A20B0C9535A177D8
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk7E3lsACgkQNak7dOguQglZoQD/Wun5uNTNkrhxi/da+qIAF+Ny
4PvBS+Z1oD9ntWoXbkMBAIwrAVo9y6I29Iqz1bQBeYEwfn79zjEuNmctpt5f60ku
=A6gu
-----END PGP SIGNATURE-----

--------------enig70CA9055A20B0C9535A177D8--

