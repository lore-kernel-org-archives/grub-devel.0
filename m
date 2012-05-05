Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SQhtP-0001RX-0q
	for mharc-grub-devel@gnu.org; Sat, 05 May 2012 12:31:35 -0400
Received: from eggs.gnu.org ([208.118.235.92]:53734)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SQhtM-0001RG-Lt
	for grub-devel@gnu.org; Sat, 05 May 2012 12:31:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SQhtK-0007Eh-Rw
	for grub-devel@gnu.org; Sat, 05 May 2012 12:31:32 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:42998)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SQhtK-0007ED-J9
	for grub-devel@gnu.org; Sat, 05 May 2012 12:31:30 -0400
Received: by werb14 with SMTP id b14so2042202wer.0
	for <grub-devel@gnu.org>; Sat, 05 May 2012 09:31:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=RYUhzeLYxb5UJub0YILJBYlUSlXYyVx4x1hxqQ4iyS8=;
	b=SO73533L8SuxtO73hyabWm0bWXgZXia4MVvhy+EHyNsfE0HdJpgRmMBNL92XP08A8p
	oo/Bp6dGzwMTa0DmIHIW9TOAUd0W6I8o6i35B9miFPkulINd1gG+HoNlh2UWfJ0KhLki
	s5oASKv08atdE20nx3O2T78LyDnrH1pEcKsEIoYxYIev3gKrZvhYftygw+A2OqIvzR5d
	vPjdGFlPAJjNSfbOfgO/Cebfp6zGfexMlpeLNR07nm7i4i/LZB4tNbaluXuNxpeyfMhQ
	p1KnsAMmUyknCjBAcbu+btTY8qdKJh5BEcyAhmq2Iv1hSPRkZ7fXwVKh+eetRU0P22LO
	zC3Q==
Received: by 10.216.198.154 with SMTP id v26mr6440106wen.74.1336235487663;
	Sat, 05 May 2012 09:31:27 -0700 (PDT)
Received: from debian.x201.phnet (238-75.78-83.cust.bluewin.ch. [83.78.75.238])
	by mx.google.com with ESMTPS id n20sm10773274wiw.5.2012.05.05.09.31.25
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 05 May 2012 09:31:26 -0700 (PDT)
Message-ID: <4FA555DB.6010009@gmail.com>
Date: Sat, 05 May 2012 18:31:23 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: How to modify "grub-pc/install_devices" without dpkg-reconfigure
References: <CAHCtW1jo_B4A0Ma3==7vaS7RV+Sgk693W2gVy+aCMheko55u7Q@mail.gmail.com>
In-Reply-To: <CAHCtW1jo_B4A0Ma3==7vaS7RV+Sgk693W2gVy+aCMheko55u7Q@mail.gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigEC3AC68F0EFBEAE6E94F000E"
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
X-List-Received-Date: Sat, 05 May 2012 16:31:34 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigEC3AC68F0EFBEAE6E94F000E
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 05.05.2012 18:02, yannubuntu@gmail.com wrote:
> Dear GRUB devs,
> First of all, thanks for your work.
>
> The "debconf-show grub-pc" command shows a list of parameters,
> including "grub-pc/install_devices".
> Where is located the file where this "grub-pc/install_devices"
> parameter is located, please?
This is not upstream matter. Please contact your distro.
> (i am searching a way to modify it, not via dpkg-reconfigure, but via
> a command line without user interaction)
>
> Regards
> Yann
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigEC3AC68F0EFBEAE6E94F000E
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+lVdsACgkQNak7dOguQgmbogD/WpCzBPaLFMeVHup5ytug89jm
Uj/O+zAmQgu0nkSujYsA/0U82XZXYdV4z/3qH4SMBpWBIaztAkxGrHVVmoa7V7bY
=5aEQ
-----END PGP SIGNATURE-----

--------------enigEC3AC68F0EFBEAE6E94F000E--

