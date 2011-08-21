Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QvFsO-0000NT-07
	for mharc-grub-devel@gnu.org; Sun, 21 Aug 2011 17:48:16 -0400
Received: from eggs.gnu.org ([140.186.70.92]:33549)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QvFsL-0000NF-2j
	for grub-devel@gnu.org; Sun, 21 Aug 2011 17:48:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QvFsJ-0006wQ-OF
	for grub-devel@gnu.org; Sun, 21 Aug 2011 17:48:13 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:42177)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QvFsJ-0006wK-GS
	for grub-devel@gnu.org; Sun, 21 Aug 2011 17:48:11 -0400
Received: by fxg9 with SMTP id 9so3638757fxg.0
	for <grub-devel@gnu.org>; Sun, 21 Aug 2011 14:48:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=SG50dhtJiImJEGEzU9Vw1ZIGoTi/MrHZMAsztS/O1m4=;
	b=TZ+H3rJsoPoB+pEwyYVwiZ6prGoQBHgo+9w6ZwjesgNvMHTJ0fpmB8Mzfost2kOU5W
	WHSa4szZY9fpibRE8k01u6uZHFnkWVxZvXzL1p+EA0ae501BBU23LDmb+wD3Y0NXtv6s
	qdyfYUWJ7bkcrsMQj6LgKU+HtEG0ULuMo4v1M=
Received: by 10.223.102.10 with SMTP id e10mr2555926fao.55.1313963290660;
	Sun, 21 Aug 2011 14:48:10 -0700 (PDT)
Received: from debian.x201.phnet (122-99.203-62.cust.bluewin.ch
	[62.203.99.122])
	by mx.google.com with ESMTPS id p4sm3314452fah.25.2011.08.21.14.48.08
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 21 Aug 2011 14:48:09 -0700 (PDT)
Message-ID: <4E517D10.4010702@gmail.com>
Date: Sun, 21 Aug 2011 23:48:00 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.20) Gecko/20110820 Iceowl/1.0b2 Icedove/3.1.12
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Request for review of attached patches for hybrid GPT/MBR
References: <20110821213019.GA17168@leaf>
In-Reply-To: <20110821213019.GA17168@leaf>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig468B8BED62EA47383454EFB7"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.41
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
X-List-Received-Date: Sun, 21 Aug 2011 21:48:14 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig468B8BED62EA47383454EFB7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 21.08.2011 23:30, Josh Triplett wrote:
> Very impressive work!
>
> Do you know if the approach you use for hybrid images could also work
> (with adaptation) for the existing hybrid images bootable via USB or CD=

> .iso?  I'd love to create combination images which can work via all the=

> methods you mention and also work as a CD .iso.
>
His work has nothing to do with creating hybrid images. And it's only
about GRUB accepting broken partition tables.
> You might also find http://mjg59.dreamwidth.org/4957.html useful.
>
> Thanks,
> Josh Triplett
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig468B8BED62EA47383454EFB7
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk5RfRcACgkQNak7dOguQgld9QEAqJiOogWrYNXI1WFe1zg69SCk
oaDZRx0VqSngxyRapfYA+weMDpZlHb03f1oKSiGx7IK4VkCxazKAmGRubqFsELSx
=AK31
-----END PGP SIGNATURE-----

--------------enig468B8BED62EA47383454EFB7--

