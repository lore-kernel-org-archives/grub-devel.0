Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGDQB-0007cz-VU
	for mharc-grub-devel@gnu.org; Thu, 03 Dec 2009 10:16:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGDQ8-0007Zm-0S
	for grub-devel@gnu.org; Thu, 03 Dec 2009 10:16:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGDQ1-0007T9-Rc
	for grub-devel@gnu.org; Thu, 03 Dec 2009 10:16:38 -0500
Received: from [199.232.76.173] (port=34072 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGDQ1-0007Sn-Gz
	for grub-devel@gnu.org; Thu, 03 Dec 2009 10:16:33 -0500
Received: from mail-ew0-f210.google.com ([209.85.219.210]:40835)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NGDQ0-00081p-TP
	for grub-devel@gnu.org; Thu, 03 Dec 2009 10:16:33 -0500
Received: by ewy2 with SMTP id 2so577813ewy.8
	for <grub-devel@gnu.org>; Thu, 03 Dec 2009 07:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=ps8GvbuM8MZP8X9G1Nq0OUfGgRIXtL83uCQ9qaT/V+s=;
	b=kjaiq7qdX9frtHgBMxkx3kZLoDzkfhUfgd0gCTwiVkd9WD4siSp+dfJQFgv7nvcOwU
	paCB6zkSu89WC2l+P8kZc4gRV1aGOPWrGVf8k0m05VK0YcEk/sB4ycyOvzDxtVbR7p6Q
	rlA/6Aak/i5yNbYQ038Smc6Na54AbFdktGHcc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=Xw5U2Vev7WMTfOJukgk0Gv1iCq+Fc/Ls13l8aqpzatx5snJOBUa9GaRxsI639Ju/3k
	zNXIuv5bgCvlQLZfNm6S7pNWQCnKo+YRwEmpZ0sJf75zABhpuqwB70KTNbExhBjHNDsv
	WmNGUkqDjvzQN1ZiiI6S06WxgsXuFIeWlycak=
Received: by 10.213.24.2 with SMTP id t2mr9279842ebb.23.1259853390411;
	Thu, 03 Dec 2009 07:16:30 -0800 (PST)
Received: from debian.bg45.phnet (gprs08.swisscom-mobile.ch [193.247.250.8])
	by mx.google.com with ESMTPS id 16sm1361134ewy.10.2009.12.03.07.16.26
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 03 Dec 2009 07:16:27 -0800 (PST)
Message-ID: <4B17D641.4070000@gmail.com>
Date: Thu, 03 Dec 2009 16:16:17 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20091202202646.GD23641@turki.gavron.org>
In-Reply-To: <20091202202646.GD23641@turki.gavron.org>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigCF7C9245A7AF2348406200FA"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: USB device not seen by grub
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
X-List-Received-Date: Thu, 03 Dec 2009 15:16:41 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigCF7C9245A7AF2348406200FA
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Chris Jones wrote:
> I am trying to have grub boot off a partition on a USB stick.
>
>  =20
You can't chainload to disk invisible by BIOS. But you can load
supported OSes from it.
> I issued the following command from the grub command line:
>
> % insmod uhci
>
> grub was hung and I had to do a hard reset.
>  =20
Can you issue:
debug=3Dall
insmod uhci
insmod usbms
debug=3Dall
ls -l
debug=3D
ls -l
And to post the result?
> Is this to be expected, considering that this is a fairly old system an=
d
> the BIOS knows nothing about USB devices.
>
> Thanks,
>
> CJ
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



--------------enigCF7C9245A7AF2348406200FA
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAksX1kkACgkQNak7dOguQgmHqAD/eW6ajR3wIX69gVv0NdCqIz4z
5ccwJVpKtbtd0w9B6fYBAIXfxULHlJoDKv3MLkKCbYzubF/3bL06ofKDyHpfr70V
=cGhB
-----END PGP SIGNATURE-----

--------------enigCF7C9245A7AF2348406200FA--


