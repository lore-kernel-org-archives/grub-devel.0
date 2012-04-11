Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SHwIp-0005N6-Jx
	for mharc-grub-devel@gnu.org; Wed, 11 Apr 2012 08:05:35 -0400
Received: from eggs.gnu.org ([208.118.235.92]:46435)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SHwIm-0005Lz-Q2
	for grub-devel@gnu.org; Wed, 11 Apr 2012 08:05:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SHwIk-0006DP-Ng
	for grub-devel@gnu.org; Wed, 11 Apr 2012 08:05:32 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:38288)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SHwIk-0006DC-Er
	for grub-devel@gnu.org; Wed, 11 Apr 2012 08:05:30 -0400
Received: by eaal1 with SMTP id l1so207958eaa.0
	for <grub-devel@gnu.org>; Wed, 11 Apr 2012 05:05:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=Dlw2KbrEORZ30scelCiRzMCLAZvW6FW8Fyj4IjcL6gA=;
	b=f22g6Rt2y0VGqcZ+e0xuE0OjDE9IiicA1y+vjYJ/UFdvdgLwl6qQqhiMx6N/JnGlNg
	zDZRo+SJ5xgCKMmiJs+ceIQgUwY8Ru3setuLuGPmM9meXzI3k/I2KXlpbOawm5PZsSjh
	SeahkWZ+tfUQ2SMaGZVpl5lEJE/+VOnFQVmbiKTxBkEZbyD9ntgK+GZ606gk8HU6bq2U
	1xYB5XzvOJcSt7w0LJP2S1Sa+VgSjS59HUmcBm47EsRVYvES+Du2GoUnU+ZpnT/WZ5e/
	pR67u2gsDcN/6BnTFbG+8jAqZHBa5UMJWCGDtM7FXU96KtRm+zM8DM8Y8uZGWIlda+9t
	e7KA==
Received: by 10.213.10.69 with SMTP id o5mr947572ebo.91.1334145928444;
	Wed, 11 Apr 2012 05:05:28 -0700 (PDT)
Received: from debian.x201.phnet (public-docking-hg-6-206.ethz.ch.
	[129.132.216.206])
	by mx.google.com with ESMTPS id z47sm11500619een.5.2012.04.11.05.05.26
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 11 Apr 2012 05:05:26 -0700 (PDT)
Message-ID: <4F857384.10907@gmail.com>
Date: Wed, 11 Apr 2012 14:05:24 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Improve support for genkernel in 10_linux
References: <4F80B7AE.9000607@gentoo.org> <4F84F2D4.9030305@gentoo.org>
In-Reply-To: <4F84F2D4.9030305@gentoo.org>
X-Enigmail-Version: 1.4
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigB410B06898D768C58C4A7311"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.215.169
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
X-List-Received-Date: Wed, 11 Apr 2012 12:05:34 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigB410B06898D768C58C4A7311
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 11.04.2012 04:56, Mike Gilbert wrote:
> On 04/07/2012 05:54 PM, Mike Gilbert wrote:
>> Secondly, genkernel looks for the "real_root" kernel command line opti=
on
>> to determine the root filesystem. This is a holdover from the days whe=
n
>> we used true initrd images and we needed to use root=3D/dev/ram0.
>>
> It was brought to my attention that genkernel's initramfs code will in
> fact utilize "root" if "real_root" is unset. This part of my previous
> patch is therefore pointless.
>
> I have attached a revised patch containing only the changes necessary t=
o
> detect a genkernel initramfs image.
>
pushd/popd isn't POSIX so we can't use it in our scripts. Also I don't
feel like glob expansion is the right thing to use here. Why not infer
the architecture from uname ?
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigB410B06898D768C58C4A7311
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+Fc4QACgkQNak7dOguQglmXwD/RHMZQyEalvYBJPkl8kpxICF+
6339ny31S21ED0bAaPUA/1X1g7hA4QrWlfcs/Ziub9NXTuYUDA0k9fQIUFHvWd4s
=iAuq
-----END PGP SIGNATURE-----

--------------enigB410B06898D768C58C4A7311--

