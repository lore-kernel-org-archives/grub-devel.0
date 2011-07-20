Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Qjfy9-00085y-6O
	for mharc-grub-devel@gnu.org; Wed, 20 Jul 2011 19:14:21 -0400
Received: from eggs.gnu.org ([140.186.70.92]:52519)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Qjfy6-00084f-5r
	for grub-devel@gnu.org; Wed, 20 Jul 2011 19:14:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Qjfy3-0001n5-3S
	for grub-devel@gnu.org; Wed, 20 Jul 2011 19:14:17 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:33430)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Qjfy2-0001mz-Fz
	for grub-devel@gnu.org; Wed, 20 Jul 2011 19:14:14 -0400
Received: by wwf22 with SMTP id 22so585235wwf.30
	for <grub-devel@gnu.org>; Wed, 20 Jul 2011 16:14:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=mIlzs4EfRlWxEPbP3LAbQTySYCfcLwAV2dWEJzu1cro=;
	b=uEgTn92mXSh+2t/z1maHNOhbc7Wiw2Pbd1pnX2wXBlff2dGSWyiYWnsy862xAgh0lo
	JeSifCvWPxUafzjlP/TCMHvN4306608OJ0wWxfibv/vcX2U/BjYmYPG5i9Jb9RiFewOE
	QZMqnq3oT5kgrq1qrWPhwgbNZTkuv9lJmCrdA=
Received: by 10.227.166.9 with SMTP id k9mr8012415wby.57.1311203651239;
	Wed, 20 Jul 2011 16:14:11 -0700 (PDT)
Received: from debian.x201.phnet (24-148.203-62.cust.bluewin.ch
	[62.203.148.24])
	by mx.google.com with ESMTPS id fx12sm568715wbb.25.2011.07.20.16.14.08
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 20 Jul 2011 16:14:10 -0700 (PDT)
Message-ID: <4E27613E.1080306@gmail.com>
Date: Thu, 21 Jul 2011 01:14:06 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.18) Gecko/20110626 Iceowl/1.0b2 Icedove/3.1.11
MIME-Version: 1.0
To: Samuel Thibault <samuel.thibault@ens-lyon.org>
Subject: Re: grub2 claims grub.cfg is out of partition
References: <1311198605.2740.58.camel@x60> <4E27506F.6040702@gmail.com>
	<1311200227.2740.60.camel@x60>
	<20110720222808.GE7303@const.famille.thibault.fr>
	<4E275757.6010601@gmail.com>
	<20110720225411.GH7303@const.famille.thibault.fr>
In-Reply-To: <20110720225411.GH7303@const.famille.thibault.fr>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig22EA29AF0A96DCC590DA1B68"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
Cc: The development of GNU GRUB <grub-devel@gnu.org>, 634799@bugs.debian.org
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
X-List-Received-Date: Wed, 20 Jul 2011 23:14:19 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig22EA29AF0A96DCC590DA1B68
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 21.07.2011 00:54, Samuel Thibault wrote:
> Vladimir '=CF=86-coder/phcoder' Serbinenko, le Thu 21 Jul 2011 00:31:51=
 +0200, a =C3=A9crit :
>> On 21.07.2011 00:28, Samuel Thibault wrote:
>>> tags 634799 + upstream patch
>>> thanks
>>>
>>> Hello,
>>>
>> I've looked into it and arrived to the similar conclusion that the
>> grub.cfg.new with inode =3D 0 is the problem. However I think no such
>> entries should be there in the first place.
> Mmm, the following spec seems to say it is valid:
>
> http://www.nongnu.org/ext2-doc/ext2.html#IFDIR-INODE
>
> A value of 0 indicate that the entry is not used.
>
Even in this case I'd recommend avoiding creating such entries since
various third-party extN software (inclusive readers for other OS) is
tailored for Linux flavour. Being nearer to this de-facto reference
would facilitate interoperation. (but as I said GRUB implementation is
to be fixed regardless)
> Samuel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig22EA29AF0A96DCC590DA1B68
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4nYT4ACgkQNak7dOguQgnNjwEAs0iMBxbRyRMPt4IggDCaYgx4
t+XYVR0ADF4sMOejzAUBAMM1DOgKWlpr56gX4fiqfYdV7pQp8jLWme0A0rAu5M8w
=Yk1X
-----END PGP SIGNATURE-----

--------------enig22EA29AF0A96DCC590DA1B68--

