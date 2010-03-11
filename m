Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NpkJY-0004TP-6u
	for mharc-grub-devel@gnu.org; Thu, 11 Mar 2010 10:28:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NpkJW-0004S7-M9
	for grub-devel@gnu.org; Thu, 11 Mar 2010 10:28:42 -0500
Received: from [140.186.70.92] (port=58364 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NpkJV-0004RB-On
	for grub-devel@gnu.org; Thu, 11 Mar 2010 10:28:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NpkJU-0000K7-I4
	for grub-devel@gnu.org; Thu, 11 Mar 2010 10:28:41 -0500
Received: from mail-bw0-f219.google.com ([209.85.218.219]:63382)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NpkJU-0000Jy-D4
	for grub-devel@gnu.org; Thu, 11 Mar 2010 10:28:40 -0500
Received: by bwz19 with SMTP id 19so139780bwz.26
	for <grub-devel@gnu.org>; Thu, 11 Mar 2010 07:28:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=dOl7w6e5mheTuihbXYH1Y9kOlIcG1iXrXnbMGrh0+m8=;
	b=a/epeixEHSFG2qo9r+oyifJHyM0thXPcwTe8RxK/ayAKcfCUjoRb3izTX4/wZZ7PI5
	+PPt1Ipr9m6fsokqs+S1Un0QMOQIIdDB00Ga+5YmTI5oW61P8y01PuBRiw/slSxmXvnH
	hwXGDU+ybOa4Axh/hZHBuqvO0pKlvVnKpGnhc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=aQ7h80u+puFthI1WXCq//Lhdj7TbKttZN8nft2+1xZwzp8L00UC+6EM2ugsvVm3b0W
	LYApwRP7mHjwmyWEaEI9rnRmKgRPzCKFxkfpmlA9380VB819TQ4KrKq95p92U2lZnN+y
	1BykG8hdQCCgdlLu9FmRXViE3bWFBtYWrcLEA=
Received: by 10.204.145.14 with SMTP id b14mr2563415bkv.142.1268321318471;
	Thu, 11 Mar 2010 07:28:38 -0800 (PST)
Received: from debian.bg45.phnet (public-docking-hg-3-169.ethz.ch
	[129.132.246.169])
	by mx.google.com with ESMTPS id 16sm52060bwz.13.2010.03.11.07.28.36
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 11 Mar 2010 07:28:36 -0800 (PST)
Message-ID: <4B990C1C.80404@gmail.com>
Date: Thu, 11 Mar 2010 16:28:28 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <3c6a49541003110649r3abf42bu772d6b50537cc0fc@mail.gmail.com>
In-Reply-To: <3c6a49541003110649r3abf42bu772d6b50537cc0fc@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigE51D2134AAB8FE0092CD45AC"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Scripts to compile grub2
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
X-List-Received-Date: Thu, 11 Mar 2010 15:28:43 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigE51D2134AAB8FE0092CD45AC
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

KESHAV P.R. wrote:
> I have written a few linux shell scripts which can help in compiling
> grub2 in BIOS mode and EFI mode (the only booting methods I use).
> Suggestions for these scripts are welcome. This is my smallest
> contribution to the grub2 community (I am not a programmer). Thank you
> all for a wonderful boot-loader.
>
> grub2-linux-scripts-sk.4shared.com
>
>  =20
Do you think anybody of qualified people is ok to spend 10 minutes to
understand a stupid sharing platform to download 10K files? If you want
for people even to just look at your scripts use text attachments
> For those who use GPT Partitioning like me, this is a wonderful
> program, you can actually play with GPT : http://rodsbooks.com/gdisk/
>
>  =20
This is not a place for placing ads
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigE51D2134AAB8FE0092CD45AC
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkuZDCMACgkQNak7dOguQgkaLgD9ELuQy/DkusFE/xh35pV8+8hg
pIIojU40Hv7qvUwxkFAA/RHYD/dyxAxf3gwMqPcYwXdkuOQMKYYOJU5ak5udGCfe
=QK3P
-----END PGP SIGNATURE-----

--------------enigE51D2134AAB8FE0092CD45AC--


