Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VnMIh-00045u-S2
	for mharc-grub-devel@gnu.org; Mon, 02 Dec 2013 00:44:07 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44743)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VnMIa-00044A-6O
	for grub-devel@gnu.org; Mon, 02 Dec 2013 00:44:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VnMIT-0007mr-Kn
	for grub-devel@gnu.org; Mon, 02 Dec 2013 00:44:00 -0500
Received: from mail-ea0-x22b.google.com ([2a00:1450:4013:c01::22b]:65164)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VnMIT-0007ml-Dj
	for grub-devel@gnu.org; Mon, 02 Dec 2013 00:43:53 -0500
Received: by mail-ea0-f171.google.com with SMTP id h10so8626169eak.30
	for <grub-devel@gnu.org>; Sun, 01 Dec 2013 21:43:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=E0Xc9lok3Th7xE89LyzCARiVNj4T2Ox9QZKW1JuIDTI=;
	b=zRRqKSUhUS/RgCD4cRlDmrSWf7xuj3YFXgZepr3m0mfxeECfZ68bKDmFw45qKEMEGo
	++B3cKKMdKMQf7tIynU1GbTekklqGwiLJOdwNXj4QbKaRHwDbdtX8TEIWIjfsmhK7ViG
	30Gu67hMuG0t/Y3DmnL/pzWhySqArXBqN/+VHggT19nbNaAabRbEPy213mdim1/yQZnv
	H0vnjGGnpdThEadhnY66oXopgDx1dAbZBsQj9kHnAohOU1RL571arHnnLVAO4iv6vkfp
	5CGMohO/eJLWerGs4AtJ4QFK21Ss9+DWLp5lKfVkkAz5qohMiR+kV/blzyBdqnVeOfgM
	mj5Q==
X-Received: by 10.15.35.67 with SMTP id f43mr120258eev.100.1385963032495;
	Sun, 01 Dec 2013 21:43:52 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id 4sm54851716eed.14.2013.12.01.21.43.51
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 01 Dec 2013 21:43:51 -0800 (PST)
Message-ID: <529C1E15.8070207@gmail.com>
Date: Mon, 02 Dec 2013 06:43:49 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] fix use of grub-probe instead of ${grub_probe}
References: <1385713091-32204-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1385713091-32204-1-git-send-email-arvidjaar@gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2AEGCOSACXXNMLFQOLPKI"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22b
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
X-List-Received-Date: Mon, 02 Dec 2013 05:44:06 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2AEGCOSACXXNMLFQOLPKI
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Go ahead.
On 29.11.2013 09:18, Andrey Borzenkov wrote:
> ---
>  util/grub.d/30_os-prober.in | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/util/grub.d/30_os-prober.in b/util/grub.d/30_os-prober.in
> index 3d1b938..0470e66 100644
> --- a/util/grub.d/30_os-prober.in
> +++ b/util/grub.d/30_os-prober.in
> @@ -112,7 +112,7 @@ for OS in ${OSPROBED} ; do
>    LONGNAME=3D"`echo ${OS} | cut -d ':' -f 2 | tr '^' ' '`"
>    LABEL=3D"`echo ${OS} | cut -d ':' -f 3 | tr '^' ' '`"
>    BOOT=3D"`echo ${OS} | cut -d ':' -f 4`"
> -  UUID=3D"`grub-probe --target=3Dfs_uuid --device ${DEVICE%@*}`"
> +  UUID=3D"`${grub_probe} --target=3Dfs_uuid --device ${DEVICE%@*}`"
>    EXPUUID=3D"$UUID"
> =20
>    if [ x"${DEVICE#*@}" !=3D x ] ; then
>=20



------enig2AEGCOSACXXNMLFQOLPKI
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKcHhUACgkQmBXlbbo5nOuMngD/YbJMmAZB6A32TlLrPgEJmrEY
4JwwiCaV3ZVXSqdN+EUA+gPQSkwj/ND+FQ+yZOXZtWrs6XISaxaJTWeCZirtboMa
=YQas
-----END PGP SIGNATURE-----

------enig2AEGCOSACXXNMLFQOLPKI--

