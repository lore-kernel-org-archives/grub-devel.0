Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oollr-00081h-6M
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2010 19:22:11 -0400
Received: from [140.186.70.92] (port=41038 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oollk-0007zJ-HP
	for grub-devel@gnu.org; Thu, 26 Aug 2010 19:22:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Oollf-0005cG-RB
	for grub-devel@gnu.org; Thu, 26 Aug 2010 19:22:04 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:54021)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Oollf-0005c6-Mf
	for grub-devel@gnu.org; Thu, 26 Aug 2010 19:21:59 -0400
Received: by bwz6 with SMTP id 6so1930240bwz.0
	for <grub-devel@gnu.org>; Thu, 26 Aug 2010 16:21:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=pvIoK1LGMqd4kHJb27tYuy+jRb1cQgw3dJex8akHu5o=;
	b=Dk/H7jfM27jKao8+6ju0jOGz6FTpcFJhf89ut9V2Sswu0P/3EVTczok7aKuhA8mXix
	bkFfDdJ6xT62RLyx0XQ7lnwt99qrOT3Vi9FxOw5YqhbJuH9Fq0oTTXLxE4WFuLvyP8lQ
	Jrcy+XjgsJCu4lMHHsaaPdi8hFuqBFQx6atZs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=LHZvmWd91EmZyMMoPlo/2PIDicPJOtspUvAyb9ER0QXlIISsC2Fv/9Gq0cmzMl9I3v
	shuW9ctlGQcAvDStfxxdLJudmquLiGc0bA+jQJ82QLR3VEEgKZksQt7JYK/9tGCrzGo7
	tP+FmuukndzbYV/HBTeDIOQChJjT6HpKK+Erw=
Received: by 10.204.136.71 with SMTP id q7mr6877688bkt.111.1282864918870;
	Thu, 26 Aug 2010 16:21:58 -0700 (PDT)
Received: from debian.bg45.phnet (gprs07.swisscom-mobile.ch [193.247.250.7])
	by mx.google.com with ESMTPS id s34sm2067327bkk.13.2010.08.26.16.21.56
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 26 Aug 2010 16:21:57 -0700 (PDT)
Message-ID: <4C76F714.902@gmail.com>
Date: Fri, 27 Aug 2010 01:21:56 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <D1A3B6E525F5F943AB9D12DED819DD5F013EAFB5@NYCMBX3.winmail.deshaw.com>
In-Reply-To: <D1A3B6E525F5F943AB9D12DED819DD5F013EAFB5@NYCMBX3.winmail.deshaw.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig9ECDDD8FFC2FB03B16C7C46F"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Chain-booting PXE bootloaders
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 26 Aug 2010 23:22:09 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig9ECDDD8FFC2FB03B16C7C46F
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 08/27/2010 01:04 AM, Turner, Ian wrote:
> Hello all,
>
> We're trying to chainload PXE bootloaders. This is required in order to=
 netboot Windows or DOS, and is also useful for Solaris jumpstart builds.=

It's not supported because of a priori no clear benefits present.
@Seth can you comment on Solaris part?
DOS is best loaded using grub+memdisk (later one is a helper available
from syslinux pages).
Could you detail the windows part?
>  Is this feature supported by GRUB? Simply running the following comman=
d line causes GRUB to read the configuration file the TFTP server, then e=
ither hang or reboot:
>
> chainloader --force /path/to/pxelinux.0
>  =20
Usually if someone tells you "wrong signature" it may mean something...
--force was added because of now dead SCO (now Tarantella, don't confuse
with Litigious Bastards) Unix. Removing it may create some hassle if
someone uses it so it's kept.
> boot
>
> Thanks in advance for your thoughts.
>
> --Ian Turner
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



--------------enig9ECDDD8FFC2FB03B16C7C46F
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkx29xQACgkQNak7dOguQgkXpgEAsDo8CRA9XI/vAcsLMa2lPjh1
I4XGmmHwtVUXE/D0SIcA/1GN3I8aNLELM0c3Ukfr6vesfRa2fwA5tqA40Kc698Aj
=ZLZN
-----END PGP SIGNATURE-----

--------------enig9ECDDD8FFC2FB03B16C7C46F--

