Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PAKxU-0007N7-Pm
	for mharc-grub-devel@gnu.org; Mon, 25 Oct 2010 07:11:20 -0400
Received: from [140.186.70.92] (port=54987 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PAKxS-0007LG-57
	for grub-devel@gnu.org; Mon, 25 Oct 2010 07:11:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PAKxR-0005oJ-EO
	for grub-devel@gnu.org; Mon, 25 Oct 2010 07:11:18 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:53104)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PAKxR-0005o6-8m
	for grub-devel@gnu.org; Mon, 25 Oct 2010 07:11:17 -0400
Received: by bwz16 with SMTP id 16so3020920bwz.0
	for <grub-devel@gnu.org>; Mon, 25 Oct 2010 04:11:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=P8eF4hTqVbfe7YyejUPuIuR6gWVInoDb4FWPZlWyixE=;
	b=CHm+ubimx4pudqMfsmzwUUOR2AKZ6OyH8U/c2Pfm+zYKHx0sEfY2fCUTqQrHg6iFdN
	7eJ/1C/0H6YH5T8C+4ZrarzQ2sqn4xf7ritG5J82IlfliLOjBGOoPC8zCIxdNkWac7TE
	txNn6k9Uhb6vhitO8973a0RyJirjrqXVIB/J0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=IvjbSRE2foxT+p9xSiF6eUlfXNGPTydCu2nJTYibltCfEklqaCpKJySzAd1IYpJcfl
	UV0TS9dkIAHUOeAxuBsCC+8E1bF5KKFuGPzIljZZCOSMlOGBZyT38M0U7zRfBlIbhbBy
	aCErcBRuw3pfeOSZBzqxOcpdyNNcX5cSN/IxQ=
Received: by 10.204.137.193 with SMTP id x1mr5024158bkt.165.1288005075871;
	Mon, 25 Oct 2010 04:11:15 -0700 (PDT)
Received: from debian.bg45.phnet (hg-public-dock-66-dhcp.ethz.ch
	[82.130.80.66])
	by mx.google.com with ESMTPS id r21sm4721152bkj.10.2010.10.25.04.11.14
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 25 Oct 2010 04:11:14 -0700 (PDT)
Message-ID: <4CC565D1.9030001@gmail.com>
Date: Mon, 25 Oct 2010 13:11:13 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.12) Gecko/20100917 Icedove/3.0.8
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4CA0FF76.90207@mur.at> <4CA24F0B.904@gmail.com>
	<4CC564E9.5020109@mur.at>
In-Reply-To: <4CC564E9.5020109@mur.at>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig087FE8838E4C4C15053065A6"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] segfault in grub-probe when spare or faulty disks are
 found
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
X-List-Received-Date: Mon, 25 Oct 2010 11:11:19 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig087FE8838E4C4C15053065A6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 10/25/2010 01:07 PM, Martin Schitter wrote:
> Am 2010-09-28 22:24, schrieb Vladimir '=CF=86-coder/phcoder' Serbinenko=
:
>> I didn't respond to the patch because it's not correct: it only
>> propagates the restriction instead of removing it. Thanks for reportin=
g
>> the issue. I'll fix it tomorrow (hopefully)
>
> the problem with version 1.x raid spare disks still exists (see also:
> http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D593652).
> could you please come up with a better solution for this problem or
> correct my patch.
>
Sorry for the delay, I had very busy period. I'll do this this evening
> thanks
> martin
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig087FE8838E4C4C15053065A6
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkzFZdEACgkQNak7dOguQgnt0wEApztNf+sdhnVuWDAyuJvBY8WQ
VqVlIkTxs4hmWVWpN94BAKL/MwvuWi4vSpCab/ZSATtYCRAcggSMwiaKpWLrx08O
=Rm/V
-----END PGP SIGNATURE-----

--------------enig087FE8838E4C4C15053065A6--

