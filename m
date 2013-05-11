Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ub3cW-0003QJ-QH
	for mharc-grub-devel@gnu.org; Sat, 11 May 2013 02:49:28 -0400
Received: from eggs.gnu.org ([208.118.235.92]:42787)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ub3cU-0003Pa-5b
	for grub-devel@gnu.org; Sat, 11 May 2013 02:49:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ub3cT-0005Br-7t
	for grub-devel@gnu.org; Sat, 11 May 2013 02:49:26 -0400
Received: from mail-ea0-x22f.google.com ([2a00:1450:4013:c01::22f]:45765)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ub3cT-0005Bi-26
	for grub-devel@gnu.org; Sat, 11 May 2013 02:49:25 -0400
Received: by mail-ea0-f175.google.com with SMTP id q10so2550295eaj.20
	for <grub-devel@gnu.org>; Fri, 10 May 2013 23:49:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=+Os3l/tauxcT2awVcI1a5p5smCMBCPqpxt/XBL+JWpE=;
	b=kH5wpAlCFjT5mkJoudOK4nNf2bFGH+R7rqR5WWbE6UotwWDqA27Mg+Mc7p16tkwZ6l
	yT85irPwMQPI41J1yb6txXe7UjITbi5BcPyMUT47PvFdz6CBgOGIk2BM1AXBmGEYQZQq
	czreAz5SAs/4A7+RWrEesmIsFXgRb1v4l8sGQmmEctULG4+zQ5LulAXTUb0M/j4lhAO4
	HAT2CzAPPjW5y6We9uASrq3uP+4g96KN3jv6V+WbX+VAH+9ierFbTyKs8CjMrpGmtA79
	f9owzWiqGV6bJRiW+7yasL8wfJ46DJG7AoZOv38C55UWaTs9U8hoQmUSJqIG5ZXByDt8
	VLpA==
X-Received: by 10.15.93.193 with SMTP id w41mr39456033eez.22.1368254964216;
	Fri, 10 May 2013 23:49:24 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPSA id e50sm8061537eev.13.2013.05.10.23.49.22
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 10 May 2013 23:49:23 -0700 (PDT)
Message-ID: <518DE9DC.1040005@gmail.com>
Date: Sat, 11 May 2013 08:49:00 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] fix grub-install efibootmgr presence test with --removable
References: <20130509104434.GG28516@rocoto.smurfnet.nu>
	<518D0AE2.4010606@gmail.com>
	<20130511084312.4bfc9ac6@opensuse.site>
In-Reply-To: <20130511084312.4bfc9ac6@opensuse.site>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig3327F7C61DD305ACFA57B895"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22f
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
X-List-Received-Date: Sat, 11 May 2013 06:49:27 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig3327F7C61DD305ACFA57B895
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 11.05.2013 06:43, Andrey Borzenkov wrote:

> =D0=92 Fri, 10 May 2013 16:57:38 +0200
> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=
=B8=D1=88=D0=B5=D1=82:
>=20
>> On 09.05.2013 12:44, Leif Lindholm wrote:
>>
>>> When executed for an EFI target, grub-install checks for the path of
>>> efibootmgr - however, this utility is not required (or used) when
>>> installing to a removable media (with --removable).
>>>
>>
>> This patch would simply ignore the problem. I comitted another fix whi=
ch
>> is cleaner.
>>
>=20
> Note that "which command" already prints error message when command was=

> not found, so additional error output is strictly speaking redundant.
>=20

It doesn't.
phcoder@debian.x201.phnet:08:48:40:~$ which ttt
phcoder@debian.x201.phnet:08:48:41:~$

>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel




--------------enig3327F7C61DD305ACFA57B895
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlGN6e0ACgkQNak7dOguQgmrugD7BEtZxztg8d0tDhtTgupv2xXk
Hsk2VdSYpsr/drLA2vIBAJXz/6jAFiOFw8mtYYMCm6ROzjb8bE6uRzd508C/M267
=fRqK
-----END PGP SIGNATURE-----

--------------enig3327F7C61DD305ACFA57B895--

