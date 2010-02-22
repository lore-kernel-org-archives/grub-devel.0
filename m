Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nja20-0001AM-GJ
	for mharc-grub-devel@gnu.org; Mon, 22 Feb 2010 10:17:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nja1y-00019s-7I
	for grub-devel@gnu.org; Mon, 22 Feb 2010 10:17:06 -0500
Received: from [140.186.70.92] (port=49217 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nja1x-00019V-GS
	for grub-devel@gnu.org; Mon, 22 Feb 2010 10:17:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Nja1w-0002J4-Ue
	for grub-devel@gnu.org; Mon, 22 Feb 2010 10:17:05 -0500
Received: from mail-bw0-f219.google.com ([209.85.218.219]:63846)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Nja1w-0002Iy-BJ
	for grub-devel@gnu.org; Mon, 22 Feb 2010 10:17:04 -0500
Received: by bwz19 with SMTP id 19so1820204bwz.26
	for <grub-devel@gnu.org>; Mon, 22 Feb 2010 07:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:cc:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=j2lz2tAh6eOVX1VPkg4p3CeyHL1nGrLvbRlSQnkmh3w=;
	b=ZHWP6MhhJhftmHYrgfxGINObUHFDgQ8lQSkCxgU6aeJnvrWYx1Eqb65MjDFzAIQ776
	eLgtnoUhyt4rFydZSpyuxFX27O72qsPnxuaArEC83Fqces7YDMjErurk7pylIgpHkMqP
	4DRL3yM/Vc9+6Y/NnHLOgkPTkmbddQENPYyQ0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=IDv2K15OIPkHlREmsmEmZYtqxv8FARn0XWLI4kHW9PhOnrOGN+V9YitAlNkz1BiZ17
	JncIWd/6jgu/Yqy4hpkQTApUQZXNLtnGQ+Xlc47lHij54nAtRNJXkYhHtxHZgG+Sw4PO
	9lYKn08U5newp32QR2mv57f7EVaCnbOBHTftQ=
Received: by 10.204.36.70 with SMTP id s6mr1899859bkd.22.1266851822912;
	Mon, 22 Feb 2010 07:17:02 -0800 (PST)
Received: from debian.bg45.phnet (gprs13.swisscom-mobile.ch [193.247.250.13])
	by mx.google.com with ESMTPS id 14sm1182621bwz.6.2010.02.22.07.17.00
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 22 Feb 2010 07:17:01 -0800 (PST)
Message-ID: <4B829FE4.2010208@gmail.com>
Date: Mon, 22 Feb 2010 16:16:52 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20100215193911.299390@gmx.net>
In-Reply-To: <20100215193911.299390@gmx.net>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigC534000F9E12DEC4EA6FD11A"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: alexander.joelly@gmx.net, 570960@bugs.debian.org
Subject: Re: Bug#570960: grub-pc: grub2 not working on lenny and squeeze
 after fresh install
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
X-List-Received-Date: Mon, 22 Feb 2010 15:17:06 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigC534000F9E12DEC4EA6FD11A
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Alexander J=C3=B6lly wrote:
> hi,
>
> i tried to install debian squeeze on an intel s3210 mainboard with an a=
reca arc-1222 hardware raid-controller, but after install the system will=
 not boot;
> grub stops after:
>
> GRUB loading..
> Welcome to GRUB!
>  =20
> i have more of these servers, and upgrading from debian lenny to squeez=
e or a fresh install dont work on any of them;
> what could be the problem here?
>  =20
I wrote instructions here
> how can i troubleshoot this?
>
> partitions:
> /dev/sda1 /boot 100mb
> /dev/sda2 /swap 8gb
> /dev/sda3 /     300gb
> /dev/sda4 /srv  4tb
>
> thx,
> alex
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigC534000F9E12DEC4EA6FD11A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkuCn+sACgkQNak7dOguQgljtgEAk/rq/TWr18o6QtD3kPvKM0wG
GY5A0gOXWuVsDMx0OKABAKU4hWOzJCnvECDyfFiGjht5RpcW3Lm6BozSKwIer2n9
=affO
-----END PGP SIGNATURE-----

--------------enigC534000F9E12DEC4EA6FD11A--


