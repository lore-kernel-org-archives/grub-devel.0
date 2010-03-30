Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NwfCx-0008Gy-09
	for mharc-grub-devel@gnu.org; Tue, 30 Mar 2010 13:26:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NwfCu-0008GJ-Ho
	for grub-devel@gnu.org; Tue, 30 Mar 2010 13:26:28 -0400
Received: from [140.186.70.92] (port=34520 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NwfCs-0008FL-Kd
	for grub-devel@gnu.org; Tue, 30 Mar 2010 13:26:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NwfCq-0003xb-Nr
	for grub-devel@gnu.org; Tue, 30 Mar 2010 13:26:26 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:65356)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NwfCq-0003xI-IV
	for grub-devel@gnu.org; Tue, 30 Mar 2010 13:26:24 -0400
Received: by bwz19 with SMTP id 19so1745bwz.26
	for <grub-devel@gnu.org>; Tue, 30 Mar 2010 10:26:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=0Z72eX5FgNNorncgJoVwJNJ+ucUQLoepaB0zLjGpwnc=;
	b=vDmPMox9DuaTUO8w9IAdw4ZKjVk0UI2K8hr8v4Lx6hQPyTY3y4svTTCNO5+19po+T9
	sWPCF1hLdmsyLKD4WvrYhBzAb0z/ZAfkC5bZs43qPR2LiCkowgvW8rVuFxpNCWhkPIim
	dHQR1hA47b3zpmdbC8u/ml/hXyjaj456e8iJE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=Nl2Gw2bz6W9cc8Rlea1MR+qg33EV3CUUHZsZS5FDMchvZhpCR8DrFgHySCRKIS7KWx
	EQQuLOaISISMb/qkULJ+8NqFC8/x+/eLRkChQ/oJRZJb89xWfQvXulOZ97YH8VNTEAUc
	8pXh2ZWh24YpPxIBGS70MsWpDF+L0XcABE0Vw=
Received: by 10.204.6.66 with SMTP id 2mr2614220bky.138.1269969983347;
	Tue, 30 Mar 2010 10:26:23 -0700 (PDT)
Received: from debian.bg45.phnet (gprs49.swisscom-mobile.ch [193.247.250.49])
	by mx.google.com with ESMTPS id 15sm3097338bwz.8.2010.03.30.10.26.21
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 30 Mar 2010 10:26:22 -0700 (PDT)
Message-ID: <4BB23431.3000007@gmail.com>
Date: Tue, 30 Mar 2010 19:26:09 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4BB0FB37.2060906@gmail.com>
	<a5d587fb1003300731g3f8ad93asb3516c8cf5517af2@mail.gmail.com>
In-Reply-To: <a5d587fb1003300731g3f8ad93asb3516c8cf5517af2@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig7822A4A02B1CB88E122E0401"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB and Google Summer of Code
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 30 Mar 2010 17:26:29 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig7822A4A02B1CB88E122E0401
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Michal Suchanek wrote:
> 2010/3/29 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com=
>:
>
>  =20
>> -Some other hardware which may contain something bootable. We will
>> probably have a network subsystem contributed by IBM before Summer so
>>    =20
>
> Is there some more information about this network  subsystem available?=

>
>  =20
No, I don't know more details myself except that I provided few
skeletons for it. When IBM is ready we'll  hear from them. Until
thentrying to push would only have negative results
> This sounds interesting.
>  =20
Yes, it does
> Thanks
>
> Michal
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig7822A4A02B1CB88E122E0401
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkuyNDkACgkQNak7dOguQgnyiwEApLtnqa5GWPMaImHzNeGN8Prf
R7XZZU7eeeZ1/tB9A1AA/2lnAsVu7yL6ICdrkS16U1P7im5viUbKgq8Tg/Bqyt6t
=IzBt
-----END PGP SIGNATURE-----

--------------enig7822A4A02B1CB88E122E0401--


