Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMcIn-0004tG-4x
	for mharc-grub-devel@gnu.org; Tue, 24 Apr 2012 05:44:53 -0400
Received: from eggs.gnu.org ([208.118.235.92]:51806)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMcIg-0004t3-BT
	for grub-devel@gnu.org; Tue, 24 Apr 2012 05:44:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMcIe-0002jl-EJ
	for grub-devel@gnu.org; Tue, 24 Apr 2012 05:44:45 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:40303)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMcIe-0002gV-59
	for grub-devel@gnu.org; Tue, 24 Apr 2012 05:44:44 -0400
Received: by werj55 with SMTP id j55so376197wer.0
	for <grub-devel@gnu.org>; Tue, 24 Apr 2012 02:44:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=/dB4VUINPXlTcsUMCJJe3X/OWzrh3wkQykvkKs2EFR4=;
	b=w7fb7HU/gBuw2bRkbN5/VVHZbul1HkIMDA6ze9usWnm2l8UFjvpelNupu02MJLt9F0
	dmeBqBGf5uvs9x1Z5vMIP2BwLNRpbnu4QumgdfmQJ1Aar+4p3pmRalC6bZY0wemiNOpG
	1iMYTJc6+Z9v+tan/Ikila5nxur/AW/4jESl4Po+zJOWfUp7rYppGlLvPlBiI5ak2nim
	Z/BksY3EUAYSofmgbyhGZDTHeyHWw1YjuFBgPLkTsfakxvqbUhGwvx9YHMFOGMyTF4CD
	9qBSFDEkoEVzSCJUY8sXi+2RP5P5nsXYu43r0rMXzdxwml5Aatj+6mX83nowaeLHD21r
	e2Mg==
Received: by 10.180.101.230 with SMTP id fj6mr29639529wib.13.1335260681125;
	Tue, 24 Apr 2012 02:44:41 -0700 (PDT)
Received: from debian.x201.phnet (39-234.197-178.cust.bluewin.ch.
	[178.197.234.39])
	by mx.google.com with ESMTPS id fz9sm28842950wib.3.2012.04.24.02.44.38
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 24 Apr 2012 02:44:39 -0700 (PDT)
Message-ID: <4F967603.6080400@gmail.com>
Date: Tue, 24 Apr 2012 11:44:35 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH,HURD] Fix grub-probe with userland partition support
References: <20120423110627.GL4755@type.famille.thibault.fr>
	<4F953A3B.3000708@gmail.com>
	<20120423212606.GV4755@type.famille.thibault.fr>
	<20120423233423.GC4755@type.famille.thibault.fr>
	<4F966A79.8050700@gmail.com>
	<20120424090056.GB4453@type.bordeaux.inria.fr>
	<4F966E6B.7010306@gmail.com>
	<20120424091627.GC4453@type.bordeaux.inria.fr>
	<4F9671D6.9000008@gmail.com>
	<20120424093627.GI4453@type.bordeaux.inria.fr>
	<20120424093823.GK4453@type.bordeaux.inria.fr>
In-Reply-To: <20120424093823.GK4453@type.bordeaux.inria.fr>
X-Enigmail-Version: 1.4
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig64304715E5FE005C246AB32B"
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
X-List-Received-Date: Tue, 24 Apr 2012 09:44:52 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig64304715E5FE005C246AB32B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 24.04.2012 11:38, Samuel Thibault wrote:
> Samuel Thibault, le Tue 24 Apr 2012 11:36:27 +0200, a =C3=A9crit :
>> Vladimir '=CF=86-coder/phcoder' Serbinenko, le Tue 24 Apr 2012 11:26:4=
6 +0200, a =C3=A9crit :
>>> Theoretically you shouldn't stop until you find the partition if you
>>> know that your device is partition
>> What do you precisely mean by "device"?
> I mean "your device", not device in general: what variable are you
> talking about in the source.
I meant: if we know that /boot/grub/grub.cfg resides on a partition then
we can iterate as long as we need to.
> Samuel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig64304715E5FE005C246AB32B
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+WdgMACgkQNak7dOguQgkgHwD9FNw6WLnzKJ+vzFBfHanmlThw
29ODBEqc/rkW7hVYvXMBAIdWTzQ0bGdE7N60gaS2d/WZHZcELCFW7zs3UrUH/yC9
=jmBi
-----END PGP SIGNATURE-----

--------------enig64304715E5FE005C246AB32B--

