Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OrGhU-0007UQ-Ox
	for mharc-grub-devel@gnu.org; Thu, 02 Sep 2010 16:48:00 -0400
Received: from [140.186.70.92] (port=52320 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OrGhR-0007TF-RM
	for grub-devel@gnu.org; Thu, 02 Sep 2010 16:47:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OrGhQ-0003D0-KI
	for grub-devel@gnu.org; Thu, 02 Sep 2010 16:47:57 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:41754)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OrGhQ-0003Cq-Ei
	for grub-devel@gnu.org; Thu, 02 Sep 2010 16:47:56 -0400
Received: by fxm3 with SMTP id 3so716255fxm.0
	for <grub-devel@gnu.org>; Thu, 02 Sep 2010 13:47:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=wv4zQcCNZrU8yKg/PMLPSnNu1Dfwvtd8PNCxMTn8MOI=;
	b=AAGbo64Orrx3x6Q1LjAIKVNsMWv38piMdAJs6B2p9GqWn1BPd2wjaV7G/eRbJU4hN4
	qfxl+LQt2kkqW9JjjyDolgEIGq5vm3Lxq0T/JaHUZxc0yOQyEKkrJOWAY+Lrq08slKlg
	WIZ01R1Jab7sKZCHxlW87XtZyBJrG9EJhgQSc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=DLrbUoyFR6WW/aS/04yRNs69vlySQvPq/UUrTeBFAgdPA+K5MRznlWC1pEonfUutGL
	Zj2sPqZ4Ghu8r+9Qo5f5cdbIQCVHF/bA5Nkb8GAdJM4dfqDK1hprwO5THI/Ebi51xU/s
	Al1nqGEau4eI7c8qcXjbcfnkyECMI/zKk8uJk=
Received: by 10.223.110.132 with SMTP id n4mr2165331fap.106.1283460474772;
	Thu, 02 Sep 2010 13:47:54 -0700 (PDT)
Received: from debian.bg45.phnet (62-156.62-81.cust.bluewin.ch [81.62.156.62])
	by mx.google.com with ESMTPS id a6sm482083faa.44.2010.09.02.13.47.52
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 02 Sep 2010 13:47:53 -0700 (PDT)
Message-ID: <4C800D77.3010005@gmail.com>
Date: Thu, 02 Sep 2010 22:47:51 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <AANLkTinz2PEyHAsLZuFCY35-VzL1tYswijd=7DWs0tn7@mail.gmail.com>
In-Reply-To: <AANLkTinz2PEyHAsLZuFCY35-VzL1tYswijd=7DWs0tn7@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig7CFAB9DC373FF0072F6F37F5"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Build system improvements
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
X-List-Received-Date: Thu, 02 Sep 2010 20:47:59 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig7CFAB9DC373FF0072F6F37F5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 08/29/2010 02:15 PM, BVK Chaitanya wrote:
> Hi,
>
>
> Attached patch has few more improvements for automake build system:
>
> 1.  It removes the need to create def-* and und-* list files for
> creating moddep.lst
>
> 2.  It removes gencmdlist.sh, genfslist.sh etc. scripts and creates
> commands.lst files only using make rules.
>
> 3.  It uses objcopy command to add .modname and .moddeps sections to
> modules, and removes the need to create mod-* files.
>
> With these improvements, number of files created in grub build is
> brought down to 1500+ from earlier 3000+.
>
>  =20
Looks good. Can someone test it on non-standard environment?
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



--------------enig7CFAB9DC373FF0072F6F37F5
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkyADXcACgkQNak7dOguQgmCUwD/QTv7MVwPbiLtTp/oVzXabCeS
VcvOsyL5izMNXeDfyv8A/j9puQj08WupQtZ7JeOrX84j8PdQPjwCYqlCYlU6Iiy3
=gY77
-----END PGP SIGNATURE-----

--------------enig7CFAB9DC373FF0072F6F37F5--

