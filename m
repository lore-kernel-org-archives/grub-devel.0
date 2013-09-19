Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VMZCU-0004Qw-KP
	for mharc-grub-devel@gnu.org; Thu, 19 Sep 2013 04:02:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55688)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VMZCR-0004QV-0k
	for grub-devel@gnu.org; Thu, 19 Sep 2013 04:02:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VMZCO-0001Fh-Um
	for grub-devel@gnu.org; Thu, 19 Sep 2013 04:02:54 -0400
Received: from mail-ea0-x229.google.com ([2a00:1450:4013:c01::229]:59481)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VMZCO-0001Fd-NM
	for grub-devel@gnu.org; Thu, 19 Sep 2013 04:02:52 -0400
Received: by mail-ea0-f169.google.com with SMTP id k11so3990182eaj.14
	for <grub-devel@gnu.org>; Thu, 19 Sep 2013 01:02:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=00jQQ5xDqyxR/XFfL0ENsG6A05MCVKINqidwExlYoas=;
	b=PtLGD5P+YgFkYS7wXJdnynBvDLPfpYK381czHfrt81eyBq6ebMB3CW+brByy8nM7pb
	ujY938NE61/je80T9NMBytGTacM/bmJg4gOCWH6KoHTvkoajsECq+z8bJo0TNfnn7V9L
	aPcSS+RWWc/bA4RqMpRaIa7xxDcMV0mDZmbhJnuu80uxQdeCDQ6W+JkUIPyqS10XJEjF
	5lA/hiHG05nUU9YZy9kUjNDSLXVkMHntenBPsFAjNnBW8xuih4OHXvhrqc7MwfLUSKb+
	0igtXwtLrTFSVENZf9fiG4oxo7IgdXjubF2dPZz4dcW59x00yMlcxI8+gN16Hk/KaTk7
	Rw8w==
X-Received: by 10.15.22.67 with SMTP id e43mr346197eeu.47.1379577771699;
	Thu, 19 Sep 2013 01:02:51 -0700 (PDT)
Received: from ?IPv6:2001:67c:10ec:3f42:8000::1340?
	([2001:67c:10ec:3f42:8000::1340])
	by mx.google.com with ESMTPSA id j7sm9166089eeo.15.1969.12.31.16.00.00
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 19 Sep 2013 01:02:50 -0700 (PDT)
Message-ID: <523AAFA9.4070901@gmail.com>
Date: Thu, 19 Sep 2013 10:02:49 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130821 Icedove/17.0.8
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] add documentation for net commands
References: <1377435959-23334-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1377435959-23334-1-git-send-email-arvidjaar@gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2QIPWIKAVUVCCVAONXXDU"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::229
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
X-List-Received-Date: Thu, 19 Sep 2013 08:02:57 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2QIPWIKAVUVCCVAONXXDU
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 25.08.2013 15:05, Andrey Borzenkov wrote:
> +defaults to 32 for IPv4 address and 128 for IPv6 address. Router is id=
entified
> +by @var{shortname} which can be used to remove it (@pxref{net_del_rout=
e}).
> +@end deffn
> +
Route, not router.
Other than this problem, go ahead.


------enig2QIPWIKAVUVCCVAONXXDU
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.14 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlI6r6kACgkQNak7dOguQgl9YgD+Nw32e18WjIi8X+qnk4FILHeX
sf8ehDP13N2ZbJo1V2AA/3dA3kdiJqsiTSvoBjvl6JGvsYvT4FhdRjqC+mRoiP2Y
=gMXQ
-----END PGP SIGNATURE-----

------enig2QIPWIKAVUVCCVAONXXDU--

