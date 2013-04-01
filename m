Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UMSKr-0006Dg-6K
	for mharc-grub-devel@gnu.org; Sun, 31 Mar 2013 20:10:53 -0400
Received: from eggs.gnu.org ([208.118.235.92]:47747)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UMSKl-0006DV-Dk
	for grub-devel@gnu.org; Sun, 31 Mar 2013 20:10:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UMSKj-0006XK-6G
	for grub-devel@gnu.org; Sun, 31 Mar 2013 20:10:47 -0400
Received: from mail-ee0-f41.google.com ([74.125.83.41]:56740)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UMSKi-0006XF-RO
	for grub-devel@gnu.org; Sun, 31 Mar 2013 20:10:44 -0400
Received: by mail-ee0-f41.google.com with SMTP id c1so882031eek.0
	for <grub-devel@gnu.org>; Sun, 31 Mar 2013 17:10:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=V+GJH0w8+sFSDSjifjEedAgcjcieBX9stT40zlhAkIs=;
	b=DPU+Y/lvPFuoWs/nBv0Ts15caWF5et1edqYPy0Z7YnBMl3JwiCm3WDkzRPyPvCT21K
	KX4/M6b+P14fH8cp81OoCf51lWt9v2pV2pa3jjd/SnaiVGpBuWQqkecSAMqNM+Bq1Ttt
	Oe222enYn8wNmfna6LAbuthV/SiYSa0hsIbjcqweZNPeeoGC4seRcdz7oV+sAjn9ZzzF
	VRMWuzeJQ+JZJsBs+WUlKFab5HRwnYdnYMYKgi0LhKuduerzlJM0gcEczzNQr25N7NK7
	NHDqI+8GENGoVlmSmMtM8GACIs4ldl5Hm3ErHErsl2RR/nywsbxDvE7d5Si66f12OCS/
	dtoQ==
X-Received: by 10.15.22.76 with SMTP id e52mr32130838eeu.7.1364775044084;
	Sun, 31 Mar 2013 17:10:44 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPS id r4sm18203709eeo.12.2013.03.31.17.10.42
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 31 Mar 2013 17:10:43 -0700 (PDT)
Message-ID: <5158D082.9080008@gmail.com>
Date: Mon, 01 Apr 2013 02:10:42 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Add DragonFly BSD disklabel64 support
References: <CAG=dCO3baBCPAdu7HjkktVsJb3YsfTb16BR_erYGJP27osioMQ@mail.gmail.com>
In-Reply-To: <CAG=dCO3baBCPAdu7HjkktVsJb3YsfTb16BR_erYGJP27osioMQ@mail.gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigB1EC17C479E8CE1DE2EE1D34"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.83.41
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
X-List-Received-Date: Mon, 01 Apr 2013 00:10:52 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigB1EC17C479E8CE1DE2EE1D34
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 26.03.2013 15:44, Rados=C5=82aw Szymczyszyn wrote:

> +      if (! (dpart.boffset && dpart.bsize))
> +	continue;

Why do you exclude partitions starting at 0?


--------------enigB1EC17C479E8CE1DE2EE1D34
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlFY0IIACgkQNak7dOguQgm2SgD/XbEC973ZN2lpq4nEfKUSgBu9
LyLC70mcyKQrm2cptl8A/1KD0TLhAchuh98LyUVlQ5eGCiE8ipB4uzQj7yJvY3nb
=uoiX
-----END PGP SIGNATURE-----

--------------enigB1EC17C479E8CE1DE2EE1D34--

