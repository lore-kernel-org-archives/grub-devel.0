Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NzTAP-0001EA-3G
	for mharc-grub-devel@gnu.org; Wed, 07 Apr 2010 07:11:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NzTAN-0001Dt-75
	for grub-devel@gnu.org; Wed, 07 Apr 2010 07:11:27 -0400
Received: from [140.186.70.92] (port=47583 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NzTAL-0001Dl-UO
	for grub-devel@gnu.org; Wed, 07 Apr 2010 07:11:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NzTAK-0001lB-Ik
	for grub-devel@gnu.org; Wed, 07 Apr 2010 07:11:25 -0400
Received: from mail-fx0-f212.google.com ([209.85.220.212]:40460)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NzTAK-0001l0-Cl
	for grub-devel@gnu.org; Wed, 07 Apr 2010 07:11:24 -0400
Received: by fxm4 with SMTP id 4so913594fxm.26
	for <grub-devel@gnu.org>; Wed, 07 Apr 2010 04:11:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=XHETXUoWn+qk4YTbGtDQoso05JvZBgkPyPJoaMIfI80=;
	b=FpCz5nR+AGLfsIyiOQjw0WcxbDGYOs1kLfHS8O77kBxCCEMJSvBD+cpVo7h7ooUz8B
	bT8JoDeEc+wOqxUSW/ff98waFTOCW9vtjvfs6kx3sOIg6eecOiueNUZQ1/17mNBSnfcc
	/GKOe2tlmTmokq+b2eAnLee8KJaWfuR6KlDrU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=xOvPQoaIRQeS7YWj/YkAlmSUCtOosVz2eEdf22A4/POlMMEJiV2xAz5YxXSsBIyNXV
	pM0NfeGPdajomTh9+8gV8ysiGwlpRK1hxKf8zKRnx7ocU4fVwzLMB2hCGbWdVNdQC2lV
	Zyn72KmLnMSSi8EzM4vm20Gz0zCmcNXe2qsW4=
Received: by 10.223.5.207 with SMTP id 15mr8960557faw.6.1270638682515;
	Wed, 07 Apr 2010 04:11:22 -0700 (PDT)
Received: from debian.bg45.phnet (149-144.203-62.cust.bluewin.ch
	[62.203.144.149])
	by mx.google.com with ESMTPS id 18sm3028816fks.35.2010.04.07.04.11.21
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 07 Apr 2010 04:11:21 -0700 (PDT)
Message-ID: <4BBC6852.1050003@gmail.com>
Date: Wed, 07 Apr 2010 13:11:14 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <d019d53c1003160256r7da222e8r1eddff583552a7cf@mail.gmail.com>
In-Reply-To: <d019d53c1003160256r7da222e8r1eddff583552a7cf@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig7ADA6660777DF8D271B18DB8"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Testcase for checking msdos and gpt partitions logic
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
X-List-Received-Date: Wed, 07 Apr 2010 11:11:27 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig7ADA6660777DF8D271B18DB8
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

BVK Chaitanya wrote:
> Hi,
>
>
> Attached patch adds a testcase for checking msdos and gpt partition
> modules, part_msdos and part_gpt.  This testcase uses parted tool to
> create disk images with different partitions and uses grub-shell to
> check whether grub is able to recognize them or not.
>
>  =20
Please commit
>  =20
> -----------------------------------------------------------------------=
-
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig7ADA6660777DF8D271B18DB8
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAku8aFgACgkQNak7dOguQgn8hgD8D52tTTRFm/szoHX1i3DRFGEn
82juViQXcZC/CbjDeoYBAKsQJBErnc84nppwTh4fFeB55nzCNX651TJh5E+2i+Gv
=EeTB
-----END PGP SIGNATURE-----

--------------enig7ADA6660777DF8D271B18DB8--


