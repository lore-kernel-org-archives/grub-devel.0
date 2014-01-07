Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W0fhc-0001OS-Kn
	for mharc-grub-devel@gnu.org; Tue, 07 Jan 2014 18:04:52 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53016)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1W0fhV-0001Dy-VU
	for grub-devel@gnu.org; Tue, 07 Jan 2014 18:04:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1W0fhR-0007eJ-Az
	for grub-devel@gnu.org; Tue, 07 Jan 2014 18:04:45 -0500
Received: from mail-qe0-x232.google.com ([2607:f8b0:400d:c02::232]:46684)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1W0fhR-0007e6-3u
	for grub-devel@gnu.org; Tue, 07 Jan 2014 18:04:41 -0500
Received: by mail-qe0-f50.google.com with SMTP id 1so1069452qec.23
	for <grub-devel@gnu.org>; Tue, 07 Jan 2014 15:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:content-type:message-id:mime-version:subject:date:references
	:to:in-reply-to;
	bh=P+PJylTaHPOFx9nLbLjheVp6B8S9Kz8npN8iQ7TXWNg=;
	b=DhEaG/IPhOSjP7uyLjhyHB/u2UA35F/JNhCNyCSHJZERkGKqxbQsTx8dtGO5yd19ey
	YRFo/KL+RurMdAO5BTbdy8Eixre1idWDfq/dw+IjWMQi44bbiHwDzn5QhpOQtZziDECl
	Rk/99H01OGT6KAkMJCTP8uPsgkVZkUu6B1gisp2GZm3rxXK2sLLuvMOfq/CLCsSjJprO
	KYu+tEc4Sf7qoMk2aPpF53EKYm85HHA1YAvOVp+wzeFNYOShgy6CfwIsTll+ZJKlAKzS
	Q4ddAwQ0g86xsMjs9WIWdb7Le45Unj8cJTIJyNtV5az+eYgdQx+HO3hg/pcUBP+O/wkS
	XqIQ==
X-Received: by 10.224.20.9 with SMTP id d9mr83027438qab.100.1389135880097;
	Tue, 07 Jan 2014 15:04:40 -0800 (PST)
Received: from [10.0.0.14] (c-50-169-245-128.hsd1.nh.comcast.net.
	[50.169.245.128]) by mx.google.com with ESMTPSA id
	o10sm107325134qaa.6.2014.01.07.15.04.38 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 07 Jan 2014 15:04:38 -0800 (PST)
From: SevenBits <sevenbitstech@gmail.com>
Content-Type: multipart/signed;
	boundary="Apple-Mail=_F402025B-43D4-4DB1-9836-F583EC5EC36A";
	protocol="application/pgp-signature"; micalg=pgp-sha512
Message-Id: <4A01F3B1-6F9C-4CB8-9F95-9F54349C0B32@gmail.com>
Mime-Version: 1.0 (Mac OS X Mail 7.1 \(1827\))
Subject: Re: [PATCH] Add apple_set_os command
Date: Tue, 7 Jan 2014 18:04:35 -0500
References: "<1388419466-2023-1-git-send-email-andreas@heider.io>"
	<CAKCeAn8755nOWScuBhhz4TdT0XPpDwBORnnOZjCnn7YyVoFJyQ@mail.gmail.com>
	<52C65CCF.7070801@gmail.com> <52C7038C.3090404@gmail.com>
	<551282a06046fa748fbc5bf982cc850e@heider.io>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <551282a06046fa748fbc5bf982cc850e@heider.io>
X-Mailer: Apple Mail (2.1827)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c02::232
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
X-List-Received-Date: Tue, 07 Jan 2014 23:04:50 -0000


--Apple-Mail=_F402025B-43D4-4DB1-9836-F583EC5EC36A
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=windows-1252

On Jan 7, 2014, at 10:19 AM, andreas@heider.io wrote:

> Am 2014-01-03 19:38, schrieb SevenBits:
>> -----BEGIN PGP SIGNED MESSAGE-----
>> Hash: SHA1
>> On 01/03/2014 01:46 AM, Vladimir '?-coder/phcoder' Serbinenko wrote:
>>> On 31.12.2013 00:11, SevenBits wrote:
>>>> On Monday, December 30, 2013, Andreas Heider wrote:
>>>> The EFI on current macbooks configures hardware differently
>>>> depending on wether it is booting Mac OS X or a different os, for
>>>> example disabling the internal GPU completely on some models.
>>>> Mac OS X identifies itself using a custom EFI protocol.
>>>> This adds a command that fakes the os identification, making all
>>>> hardware accessible.
>>>> Just a question: I do a lot of booting Linux on MacBooks, and I
>>>> frequently suffer from this issue. How do we know that this code
>>>> actually works?
>>> Run on a mac with this code and without and compare results. The
>>> ship of "works by sane design" has long since sailed away. For
>>> most manufacturers it's somewhere in Moon orbit but for apple it
>>> has long since left solar system.
>> So, Andreas, I tried your patch, and... no dice. The Mac behaves
>> exactly as before. I'm afraid it didn't appear to do anything for me.
>=20
> Hi,
> thanks for testing! I suspect that your MacBook Pro is simply too old. =
I don't know exactly when this protocol was introduced, I found =
references to it on Hackintosh-Forums from a while ago and in the Mac OS =
X internals book which is also a bit older.
>=20
> What effect exactly were you looking for? Your MBP doesn't have a =
second GPU to disable.
> Also, AFAIK the older models disable less hardware when you boot via =
EFI than the newer ones, since Bootcamp with EFI wasn't supported.

I was looking for any change in the video behavior. You are correct that =
my MBP does not have a second GPU, but I was looking for any change at =
all that might indicate the patch worked.

Anyway, the patch didn=92t work on my machine, so I guess the point is =
moot.

>=20
>> Furthermore, your patch didn't print any output. There wasn't any
>> error message returned (i.e your "Could not locate the apple set os
>> protocol." message on line 52-53). When I invoked your command from
>> the GRUB normal prompt, it DID print the message however. Perhaps it
>> doesn't fail if called from within a grub.cfg, or maybe it simply
>> doesn't print.
>=20
> If it prints something on the promt I'd say it's working as intended, =
although I'm pretty sure that I see output from it when I boot a =
grub.cfg entry.
>=20
>> The Mac that I tested on was a MacBook Pro from early 2008. Clearly,
>> this function isn't present on all models. I can try it on others and
>> seeing if it works on them, however.
>=20
> If you have the time, please do. I'd be interested in what exactly =
changes.

Perhaps it would be a good way to see which MBPs have this protocol as =
well.

>=20
>> Also, why the if statements on lines 59 and 65, which indicate =
whether
>> the OS version and/or vendor was set. What is the point of them? Why
>> not just call the functions directly?
>=20
> It's just some output so you know that the command did something.
>=20
>>> _______________________________________________ Grub-devel mailing
>>> list Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>> -----BEGIN PGP SIGNATURE-----
>> Version: GnuPG v1.4.14 (GNU/Linux)
>> Comment: Using GnuPG with Thunderbird - http://www.enigmail.net/
>> iQEcBAEBAgAGBQJSxwOMAAoJEFbRvtGxmFPELWoH+QGu7aLuDam0vY+xW8h4TdFw
>> ckY51K8vgEGlpUNvK2fwQnnAt57W3jH14HBIRY1IaC+c9XA3mooqp748xh0jfoV/
>> D95lZJuYu3XP4iFYtCehcCVOiz+x4DNXMnT6WA6hd5FjPT9xqbBqf/9RxSpN9O+i
>> ZGbSe/ZQkOvTyLXJ11L3SeTlNi9jqA03mLaMrMi7Ehb7AU3hBkiSMpiiIcUjnP3o
>> ZskQrSkguqt9Kt+FlHheTJkpAitqqJR/GpHkegg3bNGLrflacVGITMFFw0EsJP4R
>> h0fsEocfYnvSVPrw07SJVFvt2TzPGB69p5QXy11cU1ZBYUhILcG7rDTAmVctZig=3D
>> =3DwKye
>> -----END PGP SIGNATURE-----
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail=_F402025B-43D4-4DB1-9836-F583EC5EC36A
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
	filename=signature.asc
Content-Type: application/pgp-signature;
	name=signature.asc
Content-Description: Message signed with OpenPGP using GPGMail

-----BEGIN PGP SIGNATURE-----
Version: GnuPG/MacGPG2 v2.0.20 (Darwin)
Comment: GPGTools - http://gpgtools.org

iQEcBAEBCgAGBQJSzIgEAAoJEFbRvtGxmFPETgMIAKq9ZUT2tZSH29/+jVDtfJFL
SLupXUdH+NyVBK6DKLdmoA01CRaxkx7u60dRVDKjlebd5PCYvkCDNQvNnzv8A8aW
E+8b+NuvYLQQLlj033e48/zhoRImdD7H2iJs2UFe6MbBEDLVLTPl4JGMUif6hpAs
RzHImtsLukpyHi7zsA/TjeVp26crE88a+bgi2kqka4pjJK/X55cpaH/IBkLGvBAK
yBoAOReUS2BT7cZlR6mIKizNm8mf+hwkd/FgI963vj4nJWhNKsM6XgBsUhTxro6h
zMiqXaHFGbGq9+W898FN1nNy/ljkibrcEbPuiHS1R/seW4cZcp8BIR2jT//oLh8=
=2Igh
-----END PGP SIGNATURE-----

--Apple-Mail=_F402025B-43D4-4DB1-9836-F583EC5EC36A--

