Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SNn5b-0007Wt-BB
	for mharc-grub-devel@gnu.org; Fri, 27 Apr 2012 11:28:07 -0400
Received: from eggs.gnu.org ([208.118.235.92]:43467)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SNn5Z-0007Wl-1Q
	for grub-devel@gnu.org; Fri, 27 Apr 2012 11:28:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SNn5S-0006qJ-Kv
	for grub-devel@gnu.org; Fri, 27 Apr 2012 11:28:04 -0400
Received: from mail-wi0-f171.google.com ([209.85.212.171]:34597)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SNn5S-0006q5-CE
	for grub-devel@gnu.org; Fri, 27 Apr 2012 11:27:58 -0400
Received: by wibhj13 with SMTP id hj13so535100wib.12
	for <grub-devel@gnu.org>; Fri, 27 Apr 2012 08:27:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=RJgmsEuttr1YfY2HduWGSSsYIOTXDahKH9mPmTXu6HM=;
	b=EjiFfptkaynZlGaw/dVOeU5pYVQI2he9JeVzQqrLXmIhQab+wJ+kdi1DqSaBTe8jGB
	aQ40d8c3GBa7s4ZzmWstcQHhOcU5DXOrJ2y8bgg8tLOgWimHBOxLx3fS2IBmpDp60ym3
	6gGsdPp4qUmffQJJPzFgglhknYZ0avcqLP+Zp858Uua0JuwgMM0P2wciJLjGNpE8IlNQ
	ZNQH4P7zkQLoARmyaP0tQT/SkANy13s50F/i1/X989YE3IH1ZUbmfJOAD0R24ZsaiuPc
	I1phl6hPoT7ZwXmpHoxbn8IJEjaCef1EuQTxL2ANxQlABPw7tTI9FFUrzwsGvXqEMx9Q
	1BEQ==
Received: by 10.216.137.74 with SMTP id x52mr7233393wei.77.1335540475086;
	Fri, 27 Apr 2012 08:27:55 -0700 (PDT)
Received: from debian.x201.phnet (77-234.197-178.cust.bluewin.ch.
	[178.197.234.77])
	by mx.google.com with ESMTPS id b3sm5175232wib.4.2012.04.27.08.27.52
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 27 Apr 2012 08:27:53 -0700 (PDT)
Message-ID: <4F9ABAE8.8060709@gmail.com>
Date: Fri, 27 Apr 2012 17:27:36 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: grub2  loop back is not working
References: <20120427202423.1499b925@shiva.selfip.org>
In-Reply-To: <20120427202423.1499b925@shiva.selfip.org>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig13A11DF343839BC55743E7FF"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.171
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
X-List-Received-Date: Fri, 27 Apr 2012 15:28:06 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig13A11DF343839BC55743E7FF
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 27.04.2012 16:54, J. Bakshi wrote:
> Dear list,
>
> I have upgraded my grub installed in my pendrive from 1.95 to 1.99
> And now the .iso images are not booting any more. oOne such configurati=
on
> is
1.95 is very old anyway. Also now we're in release process for 2.00 and
I suggest trying latest HEAD.
"not booting" is very vague. You have to be way more precise than that
>
> `  `  `  `
>  menuentry "Ubuntu Live 11.10 64bit" {
>
> 	set root=3D(hd0,2)
>         loopback loop (hd0,2)/ubuntu-11.10-desktop-amd64.iso
>         linux (loop)/casper/vmlinuz boot=3Dcasper iso-scan/filename=3D/=
ubuntu-11.10-desktop-amd64.iso noeject noprompt --
>         initrd (loop)/casper/initrd.lz
> }
>
> ` ` ` ` `
>
> I have found only the entry having loop is causing the problem.
> How can I use the configuration in grub2 then ?
>
> Thanks
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig13A11DF343839BC55743E7FF
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+auvQACgkQNak7dOguQgnN0gD/Zg731X+CEHLfacnUNsB6Uc2E
KNYjGcHILBVppSML1QMBAJqf9yk7dE0CUr7b8O/VCb18y1R+hHQ5naYXIp27bOFD
=KISD
-----END PGP SIGNATURE-----

--------------enig13A11DF343839BC55743E7FF--

