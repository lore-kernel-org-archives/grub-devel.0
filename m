Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W4aKA-00043E-BB
	for mharc-grub-devel@gnu.org; Sat, 18 Jan 2014 13:08:50 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36980)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4aK3-00042x-NI
	for grub-devel@gnu.org; Sat, 18 Jan 2014 13:08:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4aJy-0000Ul-CS
	for grub-devel@gnu.org; Sat, 18 Jan 2014 13:08:43 -0500
Received: from mail-ee0-x230.google.com ([2a00:1450:4013:c00::230]:45231)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4aJy-0000UN-5O
	for grub-devel@gnu.org; Sat, 18 Jan 2014 13:08:38 -0500
Received: by mail-ee0-f48.google.com with SMTP id t10so2628560eei.35
	for <grub-devel@gnu.org>; Sat, 18 Jan 2014 10:08:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=u1doUysSTi1HYddyfdjsKdg5yQYQsHtNQbnzgExPwtY=;
	b=P6u+YePSm/QrVSp+v1VMcp0ElJfZEQt8ZRCcFH5c1eq5YKuYde3ftnau157IF8Oiuv
	CpNQxVDGjGbAKjKFDfD0rMsbh3qzrjSNyTb4I7lU7NaYhQ1RbLLdQK3AOiGab5j92bkV
	pYW8bPnocO5ak1QFtOGjv/v2i0NTkCcWjKfnrA6NuIPAdC4xPpWlQAAnAq+pTsOAqT2v
	jpCGY2Y4XWrY1daqwfk2XlrpjONNemtPDZMCP9bC79jKKThzCdVT8DRkd5PYwKX6KYnX
	kA+FUyktqTvFz8b95fnry86uOFLTgN/PDyKy9QAgd7Z6ifMSP8jqMWFduN5KPSWu1Rhp
	sJZQ==
X-Received: by 10.14.177.3 with SMTP id c3mr58312eem.108.1390068517199;
	Sat, 18 Jan 2014 10:08:37 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id v7sm37120140eel.2.2014.01.18.10.08.35
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 18 Jan 2014 10:08:36 -0800 (PST)
Message-ID: <52DAC323.60709@gmail.com>
Date: Sat, 18 Jan 2014 19:08:35 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] use MODULE_FILES for genemuinit* instead of MOD_FILES
References: <1390062422-18563-1-git-send-email-arvidjaar@gmail.com>	<52DAB20A.106@gmail.com>
	<20140118211202.20f09930@opensuse.site>
In-Reply-To: <20140118211202.20f09930@opensuse.site>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="vKfQVmn1NXJBfWfUSoOrpROr7WBHAjOSX"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::230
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
X-List-Received-Date: Sat, 18 Jan 2014 18:08:49 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--vKfQVmn1NXJBfWfUSoOrpROr7WBHAjOSX
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 18.01.2014 18:12, Andrey Borzenkov wrote:
> =D0=92 Sat, 18 Jan 2014 17:55:38 +0100
> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=
=B8=D1=88=D0=B5=D1=82:
>=20
>> On 18.01.2014 17:27, Andrey Borzenkov wrote:
>>>  While on it, pass detected
>>> nm arguments instead of hardcoding them.
>> please make this part a separate patch.
>=20
> is it OK to commit without this part?
>=20
could you send the remaining part alone? It's difficult to see throught
intermingled patch.
>> This would indicate that you
>> support non-portable nm output which in this branch isn't the case. Wh=
y
>> do you need it in the first place?
>>
>=20
> I do not need it for MinGW case; but it just looks incorrect in general=

> case - first we check nm arguments and then ignore it.
Because relevant support in scripts isn't available yet.
> I agree that
> mixing two patches was wrong on my side.
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--vKfQVmn1NXJBfWfUSoOrpROr7WBHAjOSX
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlLawyMACgkQmBXlbbo5nOvqVwEAnaOiZJG9TF0QlQ1wwSh5Gt0Y
/7BPwGKGQh/BxR6NvN0BAJp2297Z4wkdBSdXXa5Vwx9JQTzC7dxmDME6TnRHvJWW
=EVSR
-----END PGP SIGNATURE-----

--vKfQVmn1NXJBfWfUSoOrpROr7WBHAjOSX--

