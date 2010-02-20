Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NinBH-0006yK-W1
	for mharc-grub-devel@gnu.org; Sat, 20 Feb 2010 06:07:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NinBF-0006x9-9F
	for grub-devel@gnu.org; Sat, 20 Feb 2010 06:07:25 -0500
Received: from [140.186.70.92] (port=55895 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NinBB-0006ux-7h
	for grub-devel@gnu.org; Sat, 20 Feb 2010 06:07:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NinAk-00005P-1P
	for grub-devel@gnu.org; Sat, 20 Feb 2010 06:06:54 -0500
Received: from mail-ew0-f228.google.com ([209.85.219.228]:64637)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NinAj-00005I-R3
	for grub-devel@gnu.org; Sat, 20 Feb 2010 06:06:54 -0500
Received: by ewy28 with SMTP id 28so951417ewy.8
	for <grub-devel@gnu.org>; Sat, 20 Feb 2010 03:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=mzODDCc61C+fFEwrFsFUY74Y2KyZkGJUBxFOYbRPj5A=;
	b=vOlsLsH5xJBsvPefWVyW0Etahc+66fAgx36IjgdTyinoPHcPpTvbKEXbLaH/tExtZ4
	ot5nWPEPX7CtiwyEaQ8PDQcTqpFmZPZAXtnyexJCFOYQ022FGNhHeuLeZuVzrcHVN4xT
	Q4j4hSJ9dHVF74FYk22dHGGT08VZXmWXS4tuM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=isaQMq4zydOMhK+c0iZ0HyJebfp58mTgyroWt0R1vaoQit5qzQtrf2p7PTHmsKy3qh
	o3mzufu6a+bd5JLlDnSrd6jRYZidQW1wJMji4EpgkyM65opOuFTpgOwJ0nvvYIfm37ER
	IGBa1db1c/qnysAQNzQhIZdb63TAFqHTwNjxk=
Received: by 10.213.98.143 with SMTP id q15mr2165740ebn.67.1266664013072;
	Sat, 20 Feb 2010 03:06:53 -0800 (PST)
Received: from debian.bg45.phnet ([81.62.151.15])
	by mx.google.com with ESMTPS id 10sm3887257eyd.29.2010.02.20.03.06.49
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 20 Feb 2010 03:06:49 -0800 (PST)
Message-ID: <4B7FC248.4010208@gmail.com>
Date: Sat, 20 Feb 2010 12:06:48 +0100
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
	boundary="------------enigD080B260230E79B7AADE4696"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: (no subject)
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
X-List-Received-Date: Sat, 20 Feb 2010 11:07:25 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigD080B260230E79B7AADE4696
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
>
>  =20
Do you have access to grub rescue prompt?
The best way to debug this is to add printfs in grub code. If you
installed grub correctly it's probably a firmware bug.
> i have more of these servers, and upgrading from debian lenny to squeez=
e or a fresh install dont work on any of them;
> what could be the problem here?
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



--------------enigD080B260230E79B7AADE4696
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF0EAREKAAYFAkt/wkgACgkQNak7dOguQglF9gD9F7wxVT4r0cOwao9i3HmM9Y/D
wcc0eKUhf2a7ylT551oA8wZi8/8O4gzWnBuN3bB0DJo27pfQuqYCBLm7gB6D7B8=
=Z+bV
-----END PGP SIGNATURE-----

--------------enigD080B260230E79B7AADE4696--


