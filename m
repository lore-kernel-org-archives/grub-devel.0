Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OURG3-0008TN-Ka
	for mharc-grub-devel@gnu.org; Thu, 01 Jul 2010 17:25:19 -0400
Received: from [140.186.70.92] (port=34274 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OURFv-0008FN-RA
	for grub-devel@gnu.org; Thu, 01 Jul 2010 17:25:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OURFq-0007mx-PH
	for grub-devel@gnu.org; Thu, 01 Jul 2010 17:25:11 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:62588)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OURFq-0007mt-J5
	for grub-devel@gnu.org; Thu, 01 Jul 2010 17:25:06 -0400
Received: by bwz9 with SMTP id 9so1497755bwz.0
	for <grub-devel@gnu.org>; Thu, 01 Jul 2010 14:25:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=uKM84vEADdtRuHZ3nrFXAn81i6pR4PJG7TgM/cjodME=;
	b=nQnb5S6tP9TCa32Aiqm6nUVg0lRR5X8rx6YI/R48mIfE5MNib9Pbp9eUUCqRzI87pV
	QUv71RIiBrAlH4fSM32TlFE5tN7QAPRzkTbTHYpwd6b9OdHWYackblaZNGzY4zKBSbZ5
	0xWkbcvDTk34oRridqbs43T/9BMOYzXZV61aw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=qGCpQ8/p4RfY1GBy1jW2bsmhm2ChatAC9XDLfErH7dIv47/ZbF/nJ7/8IC2wgMhQzg
	4meqTnT9pQPn1QHKSdHaFnVD5MkSYncB0aax9ZeAjEK89tpMKyVCT3p7OwRgLHviMmP3
	HpjCoZ8GWwugKfiZgtfU7/I98PtPjNySBLVIU=
Received: by 10.204.59.134 with SMTP id l6mr30347bkh.156.1278019505553;
	Thu, 01 Jul 2010 14:25:05 -0700 (PDT)
Received: from debian.bg45.phnet ([81.62.28.146])
	by mx.google.com with ESMTPS id bh14sm14153943bkb.2.2010.07.01.14.25.03
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 01 Jul 2010 14:25:03 -0700 (PDT)
Message-ID: <4C2D07AC.6020006@gmail.com>
Date: Thu, 01 Jul 2010 23:25:00 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100515 Icedove/3.0.4
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <20100602190744.GA4058@rangda.stickybit.se>
In-Reply-To: <20100602190744.GA4058@rangda.stickybit.se>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig6C6C6385E57A0CC93096C6A3"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix root device detection for lvm2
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
X-List-Received-Date: Thu, 01 Jul 2010 21:25:17 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig6C6C6385E57A0CC93096C6A3
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06/02/2010 09:07 PM, sean finney wrote:
> Index: b/util/grub.d/10_linux.in
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- a/util/grub.d/10_linux.in
> +++ b/util/grub.d/10_linux.in
> @@ -43,7 +43,8 @@
>  esac
> =20
>  if [ "x${GRUB_DEVICE_UUID}" =3D "x" ] || [ "x${GRUB_DISABLE_LINUX_UUID=
}" =3D "xtrue" ] \
> -    || ! test -e "/dev/disk/by-uuid/${GRUB_DEVICE_UUID}" ; then
> +    || ! test -e "/dev/disk/by-uuid/${GRUB_DEVICE_UUID}" \
> +    || [ "`grub-probe -t abstraction --device ${GRUB_DEVICE} | sed -e =
's,.*\(lvm\).*,\1,'`" =3D "lvm"  ] ; then
>    LINUX_ROOT_DEVICE=3D${GRUB_DEVICE}
>  else
>    LINUX_ROOT_DEVICE=3DUUID=3D${GRUB_DEVICE_UUID}
>  =20
Applied with some chages. Thanks

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig6C6C6385E57A0CC93096C6A3
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkwtB6wACgkQNak7dOguQgkpqgD/YS1ezvhcZBvWhrEOogz7bAnW
snCjiSlscDNe6sF+Td8A/RaX90su8uAVSajmoZCyFDf8egJAvRJTOivfM6IIIxIV
=x4R6
-----END PGP SIGNATURE-----

--------------enig6C6C6385E57A0CC93096C6A3--

