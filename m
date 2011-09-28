Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R8vAp-0007WX-W5
	for mharc-grub-devel@gnu.org; Wed, 28 Sep 2011 10:31:47 -0400
Received: from eggs.gnu.org ([140.186.70.92]:55716)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1R8vAj-0007VN-So
	for grub-devel@gnu.org; Wed, 28 Sep 2011 10:31:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1R8vAi-0002M6-P3
	for grub-devel@gnu.org; Wed, 28 Sep 2011 10:31:41 -0400
Received: from mail-yi0-f41.google.com ([209.85.218.41]:43626)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1R8vAi-0002Ls-LS
	for grub-devel@gnu.org; Wed, 28 Sep 2011 10:31:40 -0400
Received: by yia25 with SMTP id 25so7606959yia.0
	for <grub-devel@gnu.org>; Wed, 28 Sep 2011 07:31:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=pHChP5vrKyNuaj/lC9S3fWKx2Tqqtb88nr7D7WuuDuY=;
	b=CU8DKZ5btVb3QEtkClHCsVfqDQmki+vzsnk1Wf8WkuAbvX+E8xhvG2RvJgWiOmPJiD
	5DcE/d3w3EPgZLawJ0EPv1LjC5bxc5zHk2AQVLBmQk4/xbOMaYD8uD3XWj+Jz+9fWjHj
	6tbRskh539H4IMmKGV0TC8GRrhgz+qx2HFRuU=
Received: by 10.216.0.2 with SMTP id 2mr1138850wea.82.1317220298927;
	Wed, 28 Sep 2011 07:31:38 -0700 (PDT)
Received: from debian.x201.phnet (public-docking-hg-6-173.ethz.ch.
	[129.132.216.173])
	by mx.google.com with ESMTPS id i29sm4755599wbp.22.2011.09.28.07.31.35
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 28 Sep 2011 07:31:36 -0700 (PDT)
Message-ID: <4E832FC6.3010601@gmail.com>
Date: Wed, 28 Sep 2011 16:31:34 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.21) Gecko/20110831 Iceowl/1.0b2 Icedove/3.1.13
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: efi boot, nvidia, macbookair3,1
References: <87fwko3ru7.fsf@research.att.com>
In-Reply-To: <87fwko3ru7.fsf@research.att.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigD90B2A059E2EFB7082D569FB"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.218.41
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
X-List-Received-Date: Wed, 28 Sep 2011 14:31:45 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigD90B2A059E2EFB7082D569FB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 26.08.2011 21:17, Trevor Jim wrote:
> Hi, I'm trying to debug nvidia graphics with EFI boot on a
> MacbookAir3,1.  Any pointers would be appreciated.
>
> EFI boots fine to console.  Black screen on xinit with nvidia driver.
>
> I hear nouveau is the same, however, the following bug report indicates=

> the problem is that nouveau (and presumably nvidia) expects the bios
> information in a different location than provided by grub:
>
>     https://bugs.freedesktop.org/show_bug.cgi?id=3D35267#c10
>
> Where would be the place to fix this?  fakebios/loadbios?  Not grub? :-=
)
You probably need to load your ACPI tables as well.
> -T
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigD90B2A059E2EFB7082D569FB
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk6DL8YACgkQNak7dOguQgkVWQD/WIXCLn3aehZzuE9nJfHs0F5v
1FzWuMQfPeCpNpNmHPABAKPK90/hQyk1I+za+HecaqNbt9jQIvWA3W3lCMVZfy/f
=6tsi
-----END PGP SIGNATURE-----

--------------enigD90B2A059E2EFB7082D569FB--

