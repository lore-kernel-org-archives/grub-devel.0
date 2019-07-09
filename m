Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hkuW6-0004IG-Mf
	for mharc-grub-devel@gnu.org; Tue, 09 Jul 2019 14:07:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49935)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <dkiper@net-space.pl>) id 1hkuW4-0004Hv-Cg
 for grub-devel@gnu.org; Tue, 09 Jul 2019 14:07:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1hkuW0-00065J-ID
 for grub-devel@gnu.org; Tue, 09 Jul 2019 14:06:58 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58683)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hkuVy-0005yP-E7
 for grub-devel@gnu.org; Tue, 09 Jul 2019 14:06:54 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48962 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1909410AbfGISGq (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 9 Jul 2019 20:06:46 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 9 Jul 2019 20:06:44 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: grub-devel@gnu.org
Cc: drummer@pobox.com, phcoder@gmail.com
Subject: Re: GRUB 2.04 release
Message-ID: <20190709180644.dfp3oww3ea6wdr53@tomti.i.net-space.pl>
References: <20190705101240.ktv37pjwb2pkbmc5@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="4agjtkukvud2wjwv"
Content-Disposition: inline
In-Reply-To: <20190705101240.ktv37pjwb2pkbmc5@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 09 Jul 2019 18:07:01 -0000


--4agjtkukvud2wjwv
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Jul 05, 2019 at 12:12:40PM +0200, Daniel Kiper wrote:
> Hi all,
>
> GRUB maintainers are proud to announce GRUB 2.04 that has been just released.
> You can find list of new features and major fixes since release 2.02 in the
> NEWS file.
>
> We would like to thank all the people who have contributed to the project.
>
> The tarball is available at https://ftp.gnu.org/gnu/grub/grub-2.04.tar.xz
> and its signature at https://ftp.gnu.org/gnu/grub/grub-2.04.tar.xz.sig
>
> Release is signed with the following fingerprint:
>   BE5C 2320 9ACD DACE B20D  B0A2 8C81 89F1 988C 2166
>
> It's also available as a signed grub-2.04 tag in official git repository.
>
> If you do not have xz support alternatively you may consider file
> https://ftp.gnu.org/gnu/grub/grub-2.04.tar.gz and its signature at
> https://ftp.gnu.org/gnu/grub/grub-2.04.tar.gz.sig
>
> If you want a binary version for Windows (i386-pc, i386-efi and x86_64-efi
> flavors) it is available under https://ftp.gnu.org/gnu/grub/grub-2.04-for-windows.zip
> and its signature at https://ftp.gnu.org/gnu/grub/grub-2.04-for-windows.zip.sig

We had to rebuild GRUB for Windows due to bug discovered in i386-pc
targets. The issue manifests more or less in the following way:

  ...
  grub-mkimage: info: reading
  C:\Temp\Download\Generate\grub-2.04-for-windows/i386-pc/lzma_decompress.img.
  grub-mkimage: error: Decompressor is too big.
  ...

New Windows ZIP archive contains a workaround for the bug. Proper fix
will be posted and merged into GRUB upstream code.

I want thank Dave for notifying us about the problem.

Daniel

--4agjtkukvud2wjwv
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEvlwjIJrN2s6yDbCijIGJ8ZiMIWYFAl0k16sACgkQjIGJ8ZiM
IWaNjhAAj4sHuCP4W2GBKr01oOzmAiscNNmbb55HmNps+iBSkTp3mwW9zLHRC6Fh
5+Ep6IjueRBafJM1E2CtaqO2SU+I8pFuQLER8tNYdTQZmcdyczXlL9peFBtj6MuK
69PhARPjsXCy60ZpxbsnJCQTEgdjpNaWmUxoi3DFxWEYSTa4OmsrhWtiWF1zLhEw
PqozfA1Yf9wR1dKNglGv/CgvmOdld6bjbLkAN+cVItWjecYRJqQKLWCHK2kY8r56
lTwN/+O22FvffOdljxguq0FduNCJIqBWILTvD0ZiF1KpAN0h9HoqarX/pWEKdUzA
zVtPmeH7r4d9XEEiuAqyvB9g4qS4d4cYWNo53likCplJ0BuqvK4XgklWs238vkpp
LWkzAPQCewt5/m028EeqQ166akHtcQJWQ/0//BlZlxHVduJguSjEZSYQwTj1hXF2
emwhvcD3siPqBdcaHtzrPUnoH9Wsmm/TYtkpe6gr/8sz7vdtypCQQpFApTAtQWrO
lbSwfBvfO6B1i5FZ+Ks+i9XzOJkGQGIqmgoHru4Icb0JAbWCRv5x4+WlrCBuVii9
l5GH+UHAGh3WFfH3elu+dTYT0R0wSIjfwDcBi/TJJCJcudCC0Ydp1iMxxvpBZA2+
XfCIs567iqSXzWYjnpVy4brKWBo9tma2bwnCl71j+3EzGmzB1R4=
=a3mc
-----END PGP SIGNATURE-----

--4agjtkukvud2wjwv--

