Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O0cVk-0000me-LR
	for mharc-grub-devel@gnu.org; Sat, 10 Apr 2010 11:22:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O0cVi-0000lQ-Ji
	for grub-devel@gnu.org; Sat, 10 Apr 2010 11:22:14 -0400
Received: from [140.186.70.92] (port=46636 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O0cVh-0000kJ-Ab
	for grub-devel@gnu.org; Sat, 10 Apr 2010 11:22:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O0cVf-00075Y-Hg
	for grub-devel@gnu.org; Sat, 10 Apr 2010 11:22:13 -0400
Received: from mail-fx0-f212.google.com ([209.85.220.212]:40887)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O0cVf-00074n-9H
	for grub-devel@gnu.org; Sat, 10 Apr 2010 11:22:11 -0400
Received: by fxm4 with SMTP id 4so3562039fxm.26
	for <grub-devel@gnu.org>; Sat, 10 Apr 2010 08:22:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=B2MXgMAJViq2zf6MlkQYffvRkj71ov/7v5tvMzXf1Dc=;
	b=NB54py7tRPZQTGyASP6jFTgl/UZ3lPBwI7DQjF0PDFjNMtu8+Dkq6/43KuW5VYjmLe
	QZkWi1zVHWV+tdEoN9XpfmR8DRPgv4mb1DPtJcN1fXS48rR2qhZzS1BHNQRomdQQe7qR
	wXU4hu/aW5u+s8nQe3SFPKbf+0JfToce9NAu0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=PVCWNKNTV8P0wVOIjQmV7rFpvIgya48vpyFVqT0VV8a2PRei9G5FhtVD3p7Jww1hmi
	Ayk24LBKxMCzCAYT7/6/8hP4hYVSl+ri3p0Ph7UEQ8M+DzVd2TfIdnyqPxf2DpLr5zax
	wUD5jcjPdyULOIUnlzYwT3bpVv9+x7f/Pyb+E=
Received: by 10.223.56.14 with SMTP id w14mr1514014fag.3.1270912929449;
	Sat, 10 Apr 2010 08:22:09 -0700 (PDT)
Received: from debian.bg45.phnet ([81.62.19.134])
	by mx.google.com with ESMTPS id 2sm5223492fks.42.2010.04.10.08.22.08
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 10 Apr 2010 08:22:08 -0700 (PDT)
Message-ID: <4BC0979F.5060002@gmail.com>
Date: Sat, 10 Apr 2010 17:22:07 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4BC06EC6.50207@gmail.com> <106360795412606@192.168.2.69>
In-Reply-To: <106360795412606@192.168.2.69>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig1343C797C75403B24F870924"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: How to prepare an ISO 9660 CD for booting via GRUB ?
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
X-List-Received-Date: Sat, 10 Apr 2010 15:22:14 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig1343C797C75403B24F870924
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Thomas Schmitt wrote:
> Hi,
>
> Strange. I run 8-RELEASE and 8-STABLE because
> of SATA differences. No problems with "make".
>
> What are the negative symptoms on your system ?
>
>
>  =20
Actually I've just checked and "make" worked too. Just I'm accustomed to
use GNU make (gmake) with all GNU programs which avoids bunch of issues


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig1343C797C75403B24F870924
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvAl58ACgkQNak7dOguQgmkagD9EwkjQxQiSeopXa1gaplTfHDb
YYYRIi/hzEnHIzoSfq4A/R+eNPmAoqwcnNL2QolWJsoMwr3BVpnjfw9P2GDg2pMc
=QvUg
-----END PGP SIGNATURE-----

--------------enig1343C797C75403B24F870924--


