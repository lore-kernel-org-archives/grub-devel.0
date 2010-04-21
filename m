Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O4WQ0-0000yK-BG
	for mharc-grub-devel@gnu.org; Wed, 21 Apr 2010 05:40:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O4WPw-0000xq-LR
	for grub-devel@gnu.org; Wed, 21 Apr 2010 05:40:24 -0400
Received: from [140.186.70.92] (port=41164 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O4WPr-0000ws-Gh
	for grub-devel@gnu.org; Wed, 21 Apr 2010 05:40:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O4WPl-000618-QM
	for grub-devel@gnu.org; Wed, 21 Apr 2010 05:40:15 -0400
Received: from mail-bw0-f225.google.com ([209.85.218.225]:45331)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O4WPl-000611-Jx
	for grub-devel@gnu.org; Wed, 21 Apr 2010 05:40:13 -0400
Received: by bwz25 with SMTP id 25so6928411bwz.8
	for <grub-devel@gnu.org>; Wed, 21 Apr 2010 02:40:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=tYOqV9SZ0hdeM34hKYZXZTHawgw9B2auI21VldnkyOA=;
	b=W7WqjnCyWqqTael/f+G9+xPB+gkBghOCoIlc7ngThvVea0Gngw543aGUlHuGqhMEUt
	nvLOeVyzAPdRLoNco7OtEt8wYOFOhpjRjOQHibxbaHmkKhTD8ofzifCwz6dbzv/4e8PZ
	Etgj7XkoCryVS3dBCoesrinvFKAk1+SNENtxU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=HHXmp1JrYkMvxgJBou2de9JGFIABGr4rTvhGFoYLKd25pPoV6hwnWQj5g7YOSi7FmH
	xFm7uERgcmOloRO3aDDjJc7tC24F0wdg5y+Q5hvvUxT1CwrXojM3nb0AyzHfnJ7Jmi1d
	ejuHeuzTVnV00jyk3krObokXdkbt2ffmJd+JI=
Received: by 10.204.2.139 with SMTP id 11mr1852324bkj.202.1271842812251;
	Wed, 21 Apr 2010 02:40:12 -0700 (PDT)
Received: from debian.bg45.phnet (public-docking-hg-3-197.ethz.ch
	[129.132.246.197])
	by mx.google.com with ESMTPS id 13sm4060197bwz.7.2010.04.21.02.40.11
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 21 Apr 2010 02:40:11 -0700 (PDT)
Message-ID: <4BCEC7FA.3050003@gmail.com>
Date: Wed, 21 Apr 2010 11:40:10 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <22824150.11271836407741.JavaMail.root@wombat>
	<p2uca0f59981004210212z9e2cc07cx3ea1c9c64f49d9cf@mail.gmail.com>
In-Reply-To: <p2uca0f59981004210212z9e2cc07cx3ea1c9c64f49d9cf@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigD534A14FB92C5E78B1053636"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB2 for UEFI crashes at startup when we got 8 gigabyte of 
 memory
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
X-List-Received-Date: Wed, 21 Apr 2010 09:40:25 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigD534A14FB92C5E78B1053636
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Bean wrote:
> On Wed, Apr 21, 2010 at 3:53 PM,  <gburanov@gmail.com> wrote:
>  =20
>> In Febryary I was testing GRUB for UEFI and noticed that it was simply=
 crashing.
>>
>> See topic
>> http://lists.gnu.org/archive/html/grub-devel/2010-02/msg00000.html
>>
>> At that time I blamed incorrect UEFI implementation on that computer (=
cause it worked fine on another one), but now I noticed that when I took =
off one memory stick, everything is working fine on that special computer=
!!!!
>>
>> So, it seems that GRUB2 is crashing on computers with  8 gb of memory =
(or more?)
>>
>> Is it known bug? Are there workarounds?
>>    =20
>
> Hi,
>
> You could try BURG and see if it has the same problem, binary package
> for EFI is available for download at:
>
>  =20
As I already told you before the bugs which are reported for GRUB2 must
be fixed in GRUB2, not in any kind of fork. Moreover any discussion of
BURG is off-topic here. And advertisement of it is not unlike spam.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigD534A14FB92C5E78B1053636
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvOx/oACgkQNak7dOguQgkcEwEAigWRGtf0Bm9p52JkQ6ZX306d
C+8qWmsE8LXX2YY/YIsA/38OHwp6oTtajeokc2HcAxdIgfsuOzfSMO6BaLJyK5XH
=7c3T
-----END PGP SIGNATURE-----

--------------enigD534A14FB92C5E78B1053636--


