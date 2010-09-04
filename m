Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OrwU4-0008Vp-7m
	for mharc-grub-devel@gnu.org; Sat, 04 Sep 2010 13:24:56 -0400
Received: from [140.186.70.92] (port=48589 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OrwU1-0008V6-Ur
	for grub-devel@gnu.org; Sat, 04 Sep 2010 13:24:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OrwU0-0007Sb-Sj
	for grub-devel@gnu.org; Sat, 04 Sep 2010 13:24:53 -0400
Received: from mail-ew0-f41.google.com ([209.85.215.41]:52833)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OrwU0-0007RH-OC
	for grub-devel@gnu.org; Sat, 04 Sep 2010 13:24:52 -0400
Received: by ewy28 with SMTP id 28so1966348ewy.0
	for <grub-devel@gnu.org>; Sat, 04 Sep 2010 10:24:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=7TDDzfyCmMfBO6AZesNICxgeKjS5M/5cs2Zjmq/tZGE=;
	b=fmNF0yHh/lDTRP4Ikt+FBHZQVo58yHW4tYxyFCQarY8b+7kgIe60sJiBhmKglUQ98l
	pH8nvl6dn+lmo2FmDUOhVPP9iqbl3LYgNuGN7XDMLoz9iL9a7gTAeOWnhbma1lzbzLle
	QDtnRprbKrGzXtby09nG3JEP+NXwHHXllYGaw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=gYtagBDTWaYB6p7F2L23u0sfpaxb5bt7zMGpkt2gSjx/LDN/LGiZKPJxfFU9gmkJ/h
	ZzQIYAOVY49LaM9raq9nv3tI3Le+C1hspSpAsPd6uIL+LVQsCUQMqwKqnlMeh2UCUA/S
	9XMykDuJS5YWNSUGC+zguCOLoAuSWf3LI/SLQ=
Received: by 10.213.19.74 with SMTP id z10mr844671eba.37.1283621091670;
	Sat, 04 Sep 2010 10:24:51 -0700 (PDT)
Received: from debian.bg45.phnet (134.110.63.81.cust.bluewin.ch
	[81.63.110.134])
	by mx.google.com with ESMTPS id z55sm4911504eeh.3.2010.09.04.10.24.48
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 04 Sep 2010 10:24:49 -0700 (PDT)
Message-ID: <4C8280D9.80705@gmail.com>
Date: Sat, 04 Sep 2010 19:24:41 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <201004082354.17974.szymon@janc.net.pl>
In-Reply-To: <201004082354.17974.szymon@janc.net.pl>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig018612AE3D032569AA4342CC"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] file easly seekable flag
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
X-List-Received-Date: Sat, 04 Sep 2010 17:24:55 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig018612AE3D032569AA4342CC
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Comitted. Thanks
On 04/08/2010 11:54 PM, Szymon Janc wrote:
> Hello,
>
> Attached patch adds new flag to file structure.
> It should be set by fs on files which cannot be easly seekable.
>
> Also makes gzio respect this flag.
>
> 01_fileseek_indent.diff contains indentation fixes only not to blackout=
=20
> 02_fileseek.diff.
>
> TODO:
> should be also set by other fs when necessary (pxe?)
>
>  =20
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig018612AE3D032569AA4342CC
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkyCgNkACgkQNak7dOguQgnq8gD/dQNfBs8C+hffllSEf/1E7vT1
eJ2w4UIdwKA7kmQcQqMA/ipgJakieBCdX/wFT8LzM1X7sBMVHJ/LbcUkyyhpt8gO
=8U36
-----END PGP SIGNATURE-----

--------------enig018612AE3D032569AA4342CC--

