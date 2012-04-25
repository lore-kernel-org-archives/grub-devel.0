Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMxh0-00051J-R9
	for mharc-grub-devel@gnu.org; Wed, 25 Apr 2012 04:35:18 -0400
Received: from eggs.gnu.org ([208.118.235.92]:48057)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMxgt-0004gj-4v
	for grub-devel@gnu.org; Wed, 25 Apr 2012 04:35:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMxgi-0004Zx-QU
	for grub-devel@gnu.org; Wed, 25 Apr 2012 04:35:10 -0400
Received: from mail-wi0-f171.google.com ([209.85.212.171]:64417)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMxgi-0004Y3-HH
	for grub-devel@gnu.org; Wed, 25 Apr 2012 04:35:00 -0400
Received: by wibhj13 with SMTP id hj13so3680471wib.12
	for <grub-devel@gnu.org>; Wed, 25 Apr 2012 01:34:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=2sysgbIf8YGkSXpCzpupShD8zCCgRaqEUXs7wHSao9o=;
	b=iiUTngjWg0pP9aSEDj//sF02DMZvlkuFLjHZ5s0XyXQ6D1P3BzZw6wt+gC6st1+NCU
	wZoHXEVkONjRbSIVO6ccoYSq1gUALRkorX4vtZPCbxTohKmdZyel0izak6AOh/Ch9VNv
	cnjztinttUa2jFSFwuZLrNnBGVrpNvoJ5VAw2/9iTE2VO46FLDM0WuAri0q84e64mARn
	dNmpsgY9K4gcnY1q1taqHb3vxu0mk99CdFXbHHFY5LzNi73rTTDq2gw6PsoRfr3DHaki
	/fkshDPKuZT5Bi7DT0DIWW3FUoEwg9q8344Sa0zwhfbuCFqQgqeFZWGA6AtT2WhnyXjg
	o2rw==
Received: by 10.180.75.241 with SMTP id f17mr4374221wiw.11.1335342898575;
	Wed, 25 Apr 2012 01:34:58 -0700 (PDT)
Received: from debian.x201.phnet (57-233.197-178.cust.bluewin.ch.
	[178.197.233.57])
	by mx.google.com with ESMTPS id u9sm35830508wix.0.2012.04.25.01.34.56
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 25 Apr 2012 01:34:57 -0700 (PDT)
Message-ID: <4F97B72E.9010400@gmail.com>
Date: Wed, 25 Apr 2012 10:34:54 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] bug fix for ntfs
References: <CAF-6-Q2=O+waSt9jaWvEzMHj5iHRBFP7TejncQ8n-S6X4Weuqw@mail.gmail.com>
	<4F956F96.6030502@gmail.com>
	<CAF-6-Q0BtFC6S0fdoUz+yRL=NGVzHBAduHcgE2OJfLBLEPJ-RA@mail.gmail.com>
	<4F957816.9030104@gmail.com>
	<CAF-6-Q0RSmZfx1hYShNjhi=eG_Dkn=8NBDB+FehEsnxv5Gj5_g@mail.gmail.com>
	<CAChj19PPZZif5AQaRe8Nx=Uwa7ot-SNM-=B3AhZ+U9Gftd1VOQ@mail.gmail.com>
	<CAF-6-Q1xAD1GwvOW9SSfsnoxRokxbpOaAynNekwmxFemCmASpg@mail.gmail.com>
	<CAChj19Oz38KvSQbTn6EGOQ4UNp4hiptKpVL1Pp18rqWfBBj+vA@mail.gmail.com>
In-Reply-To: <CAChj19Oz38KvSQbTn6EGOQ4UNp4hiptKpVL1Pp18rqWfBBj+vA@mail.gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF9CE18D1A8602E20E45FCD5A"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.171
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
X-List-Received-Date: Wed, 25 Apr 2012 08:35:18 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF9CE18D1A8602E20E45FCD5A
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 25.04.2012 08:11, Thomas Frauendorfer wrote:
> On Wed, Apr 25, 2012 at 5:01 AM, Bean <bean123ch@gmail.com> wrote:
>> Thanks for the info, I don't have any 4K drive to test. You can check
>> if ntfs fs driver is working properly since I don't remember if I have=

>> made the 1024 MFT assumption elsewhere.
> I don't know yet when I will have the time to test it because the 4k
> drives are test hardware at work.
man mkfs.ntfs:
       -s, --sector-size BYTES
              Specify  the  size of sectors in bytes. Valid sector size
values
              are 256, 512, 1024, 2048 and 4096 bytes per sector. If=20
omitted,
              mkntfs  attempts  to determine the sector-size
automatically and
              if that fails a default of 512 bytes per sector is used.
modinfo scsi_debug:
parm:           sector_size:logical block size in bytes (def=3D512) (int)=


revno: 3759
committer: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
branch nick: grub
timestamp: Fri 2012-01-20 15:01:35 +0100
message:
        Support 4K-sector NTFS.
=20
        * include/grub/ntfs.h (GRUB_NTFS_MAX_MFT): Increase to 8.
        (grub_ntfs_data): Remove blocksize.
        * grub-core/fs/ntfs.c (fixup): Fix size comparison.
        Remove data argument. All users updated.

> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigF9CE18D1A8602E20E45FCD5A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+Xty4ACgkQNak7dOguQgnc3QEAwdXa9TIkreSsyiOWJPI72Qi0
/WNdnCTs4wjpIxVgmD0A/2pyRTGdlomLeZa3AaEW29VhS2932jmrqzC7BY0AtFBZ
=fWKj
-----END PGP SIGNATURE-----

--------------enigF9CE18D1A8602E20E45FCD5A--

