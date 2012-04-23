Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMGm8-0000bB-L4
	for mharc-grub-devel@gnu.org; Mon, 23 Apr 2012 06:45:44 -0400
Received: from eggs.gnu.org ([208.118.235.92]:46528)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMGm1-0000ZG-31
	for grub-devel@gnu.org; Mon, 23 Apr 2012 06:45:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMGlz-0004pw-8z
	for grub-devel@gnu.org; Mon, 23 Apr 2012 06:45:36 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:35002)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMGly-0004po-WA
	for grub-devel@gnu.org; Mon, 23 Apr 2012 06:45:35 -0400
Received: by werj55 with SMTP id j55so9544464wer.0
	for <grub-devel@gnu.org>; Mon, 23 Apr 2012 03:45:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=v1AB58oaSXcYWow1o6thlnm0ZjbjdvPbFl1eCB97q1g=;
	b=IwpQ6azqdFjMRPZUu3n18HXU6FZlaUaJQA1n6HKPKCQS5o+Zo79WI7O1OkTx4lZGO/
	1nMZcNChz69Vxts2KBB6GSGDgGY8m8jWnGH33RZ0n1G0m41foz29mF1IwXlibNxA+vpG
	4hLpeVUpekByTLXvCwMaB5B1z0HO4FXoySHSV8PFk6BxgVIap6n4fJ4st5FtbXi0glju
	GuawsTJ6KQwmV+N8GMFP9shLA3MKYKetX44fV0f3Kf0o33YtQfzQjpqWTnjkT4wsH50k
	4tKJ9beTpr38B9MmZ/57Kp1/7p1icsrw7n4oCCWeszS73Z3/Skd/eatcbTWpGM0xyl/g
	nCMw==
Received: by 10.180.94.33 with SMTP id cz1mr20278280wib.13.1335177932681;
	Mon, 23 Apr 2012 03:45:32 -0700 (PDT)
Received: from fedora.x201.phnet (public-docking-etx-2-251.ethz.ch.
	[192.33.88.251])
	by mx.google.com with ESMTPS id n8sm33879626wix.10.2012.04.23.03.45.30
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 23 Apr 2012 03:45:31 -0700 (PDT)
Message-ID: <4F9532B5.9050701@gmail.com>
Date: Mon, 23 Apr 2012 12:45:09 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:11.0) Gecko/20120329 Thunderbird/11.0.1
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH,HURD] Fix grub-probe with userland partition support
References: <20120422182439.GE4755@type.famille.thibault.fr>
	<4F951839.4070309@gmail.com>
	<20120423094030.GB4755@type.famille.thibault.fr>
In-Reply-To: <20120423094030.GB4755@type.famille.thibault.fr>
X-Enigmail-Version: 1.4
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigDD953550E509D796E007361F"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Mon, 23 Apr 2012 10:45:42 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigDD953550E509D796E007361F
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 23.04.2012 11:40, Samuel Thibault wrote:
> Vladimir '=CF=86-coder/phcoder' Serbinenko, le Mon 23 Apr 2012 10:52:09=
 +0200, a =C3=A9crit :
>> map was never intended to be globally visible. At most perhaps
>> "semi-local" due to difficulties of split between getroot.c and hostdi=
sk.c
>> Moreover the behaviour of find_root_device must be independent of what=

>> is already in map since we don't rely anymore at map being populated a=
t
>> all and at entries only on as-needed basis.
> How can I get the same information, then? (the unix path corresponding
> to a disk opened with grub_disk_open())
The problem is bigger than just getting the device from a disk. The
problem is that you assume that grub_disk_dev_iterate will go through
the disk in question which isn't necessarily true.
> Samuel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigDD953550E509D796E007361F
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+VMrUACgkQNak7dOguQgmYYwD+LLWj6KMB1KnEIiHwdGy3W151
kTUtgQNQOeicj6b2zewA/RGJDLna5Cbvj/6zH1V2lQkJdAWgUDVMmWyfpnVMBEmZ
=b+m5
-----END PGP SIGNATURE-----

--------------enigDD953550E509D796E007361F--

