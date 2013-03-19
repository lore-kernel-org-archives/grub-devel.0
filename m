Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UHqSD-0001Dw-Bo
	for mharc-grub-devel@gnu.org; Tue, 19 Mar 2013 02:55:25 -0400
Received: from eggs.gnu.org ([208.118.235.92]:49760)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UHqSA-0001Dq-A2
	for grub-devel@gnu.org; Tue, 19 Mar 2013 02:55:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UHqS9-0006Zh-D5
	for grub-devel@gnu.org; Tue, 19 Mar 2013 02:55:22 -0400
Received: from mail-ee0-f52.google.com ([74.125.83.52]:61179)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UHqS9-0006Za-6H
	for grub-devel@gnu.org; Tue, 19 Mar 2013 02:55:21 -0400
Received: by mail-ee0-f52.google.com with SMTP id b15so51140eek.25
	for <grub-devel@gnu.org>; Mon, 18 Mar 2013 23:55:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=rW73pCPgxaUtn/7z2m9JF/AtKV1cpb6uXvYzVrdw2r0=;
	b=x3z+tf6Cjc4Ql4mBTJefbwafw3Rvyyz69lmd13HZBZ7/ZkjG/Y1DlyWADenQ5HQIlQ
	2Xliqy64UTk49PKVh3Hsr/tUrwqA9m5+ctNRATqXBbRQoVGh0qG7NFSmAF7ytaPpTawc
	GxO/ad5d+W7BWLBZLZnfvUlDdckDW2ztMd22UnJGJP36QR65UygWSptQhXgc/92KfCeg
	jOCeClvmBaLbz/Kwiq1LnQKDVA4Xyq3rIDdOU5d0XwdFXsh5fIbfo36XM8MiX9flX1Eo
	d7j/nz8i08HvuH+ZlXhIR57155EGXO092g6JJxM2YfP6Os2HmwQ9LfvIY5CvMyYaB9y8
	oD1A==
X-Received: by 10.14.210.8 with SMTP id t8mr57228981eeo.35.1363676120340;
	Mon, 18 Mar 2013 23:55:20 -0700 (PDT)
Received: from debian.x201.phnet ([217.193.148.98])
	by mx.google.com with ESMTPS id t4sm31231637eel.0.2013.03.18.23.55.19
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 18 Mar 2013 23:55:19 -0700 (PDT)
Message-ID: <51480BD4.8050507@gmail.com>
Date: Tue, 19 Mar 2013 07:55:16 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [4/4] [PATCH] incorrect calculation of radius in
	circular_progress.
References: <8469205.Z2B8CHPVqt@icedphoenix>
In-Reply-To: <8469205.Z2B8CHPVqt@icedphoenix>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF8EEFD8AB9EFE8723BA9CD33"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.83.52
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
X-List-Received-Date: Tue, 19 Mar 2013 06:55:24 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF8EEFD8AB9EFE8723BA9CD33
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 13.03.2013 11:53, Vladimir Testov wrote:

> +  int min =3D width;
> +  if (height < min) {
> +    min =3D height;
> +  }

Please avoid using variables like max/min which can easily conflict with
macros defined on some systems


--------------enigF8EEFD8AB9EFE8723BA9CD33
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlFIC9QACgkQNak7dOguQgmMyAEAhpTCAMDrdojFAbH47LEubtd4
Rqo/1ccLgwj+6aQSG7MBALcvoYMITVtYIv4xsGwdTECQHHTwuBSRrFIHo1Ar93QO
=hpwX
-----END PGP SIGNATURE-----

--------------enigF8EEFD8AB9EFE8723BA9CD33--

