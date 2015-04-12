Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YhB9H-0005zw-4N
	for mharc-grub-devel@gnu.org; Sun, 12 Apr 2015 02:13:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46994)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YhB9F-0005zm-B7
	for grub-devel@gnu.org; Sun, 12 Apr 2015 02:13:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YhB9C-0007NJ-1u
	for grub-devel@gnu.org; Sun, 12 Apr 2015 02:13:37 -0400
Received: from mail-la0-x232.google.com ([2a00:1450:4010:c03::232]:35034)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YhB9B-0007N9-Pc
	for grub-devel@gnu.org; Sun, 12 Apr 2015 02:13:33 -0400
Received: by labbd9 with SMTP id bd9so37406376lab.2
	for <grub-devel@gnu.org>; Sat, 11 Apr 2015 23:13:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type;
	bh=MsZ7BYGluoO9xKu86L7a6NArbeyFVpAKI42YDP/Zq9Q=;
	b=pMI21Mv+1QvLckUpSJBwC8VgJ3PGrW302cMR2ejlqYOoeR1cW7lbHgrFl/6EwhT6HB
	tHFruR9dFMSorFgY617M2sE4QMaKXqM8Ek8t1+z41/7r/56eQ4GddaX93fAIWTfni/Cv
	lyUrMWttNi7wrhk0Wyd9XEwzNGCQro6uZxpySvTENfaqBb/I2VG1RfqH7auGqLvKRYY5
	sU4O6c+oCt9zpVdFCmfaSRQLwcpMRchQujbC4VjUOb1gGaHtCtCvwiNEMDhu1QkeKvNF
	QRoQvICgwZ7WvDyP/eoL2YjODjQ4I2QwN/GaxTKxrZO6mlqdV1dpvCHusBbPe1leS8Q+
	eSmA==
X-Received: by 10.152.6.1 with SMTP id w1mr7845933law.91.1428819213059;
	Sat, 11 Apr 2015 23:13:33 -0700 (PDT)
Received: from opensuse.site (ppp91-76-14-38.pppoe.mtu-net.ru. [91.76.14.38])
	by mx.google.com with ESMTPSA id
	bm5sm830919lbb.25.2015.04.11.23.13.31
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 11 Apr 2015 23:13:32 -0700 (PDT)
Date: Sun, 12 Apr 2015 09:13:27 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Paul Menzel <paulepanter@users.sourceforge.net>
Subject: Re: [PATCH] docs/grub.texi: Fix spelling of cbfstool
Message-ID: <20150412091327.76e291a8@opensuse.site>
In-Reply-To: <1428781357.2723.7.camel@users.sourceforge.net>
References: <1428781357.2723.7.camel@users.sourceforge.net>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.27; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	boundary="Sig_/Cb2b9.rTA0goX8WRf8Nz+4J";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::232
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Sun, 12 Apr 2015 06:13:38 -0000

--Sig_/Cb2b9.rTA0goX8WRf8Nz+4J
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Sat, 11 Apr 2015 21:42:37 +0200
Paul Menzel <paulepanter@users.sourceforge.net> =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:

> Date: Sat, 11 Apr 2015 21:40:50 +0200
>=20
> ---
>  docs/grub.texi | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 46b9e7f..4af22af 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -5848,7 +5848,7 @@ Following variables must be defined:
> =20
>  @multitable  @columnfractions .30 .65
>  @item GRUB_PAYLOADS_DIR @tab directory containing the required kernels
> -@item GRUB_CBFSTOOL @tab cbfstoll from Coreboot package (for coreboot pl=
atform only)
> +@item GRUB_CBFSTOOL @tab cbfstool from Coreboot package (for coreboot pl=
atform only)
>  @item GRUB_COREBOOT_ROM @tab empty Coreboot ROM
>  @item GRUB_QEMU_OPTS @tab additional options to be supplied to QEMU
>  @end multitable

Applied. Thanks!

--Sig_/Cb2b9.rTA0goX8WRf8Nz+4J
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iEYEARECAAYFAlUqDQkACgkQR6LMutpd94zQyACeJZ2015YwcYP3QUPuwgk71z1B
vD0An05d3SotZVOSweYq2O4k8UFKzMgk
=xXdI
-----END PGP SIGNATURE-----

--Sig_/Cb2b9.rTA0goX8WRf8Nz+4J--

