Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMyzN-0001lF-Su
	for mharc-grub-devel@gnu.org; Wed, 25 Apr 2012 05:58:21 -0400
Received: from eggs.gnu.org ([208.118.235.92]:46463)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMyzH-0001kQ-GU
	for grub-devel@gnu.org; Wed, 25 Apr 2012 05:58:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMyzB-0001JW-CT
	for grub-devel@gnu.org; Wed, 25 Apr 2012 05:58:15 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:46956)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMyzB-0001J8-40
	for grub-devel@gnu.org; Wed, 25 Apr 2012 05:58:09 -0400
Received: by werj55 with SMTP id j55so1326767wer.0
	for <grub-devel@gnu.org>; Wed, 25 Apr 2012 02:58:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=fAgMUpX8snKOIlAMSG76H7N2+RjCIQoYMznMhnwSxOY=;
	b=W9LWJ4JLf+6VmcgBYmVHbJBSWfaEd+1im6D4rPePT5J2ok31o5CAkkUAk6+vTVq33L
	I7nxSu+S618lIARmadUp2cv1r4FdScP2Mjz40OrfbWPP13Fth6nc5y3wdrKTXEyt5aEs
	emNK4xlpC64ZSpitjo7fupPyviQ/n/xFve1R3mgPawpCvziksMcqYZPHOR8QzeClsPWP
	S43pG0fAuBEnchl7AvL6fb+T7nja/q8fLrBHGflDC+0BG6xmpQlq5mOZjkMESPAf6cmm
	7Xet0BhyzWqBo099iN7OxiL1/vGfHtXKIvxoXHS/R6zOs8MCRK7qQWpCTyNoHa2pQY+n
	DdgA==
Received: by 10.216.135.206 with SMTP id u56mr1293933wei.29.1335347886011;
	Wed, 25 Apr 2012 02:58:06 -0700 (PDT)
Received: from debian.x201.phnet (57-233.197-178.cust.bluewin.ch.
	[178.197.233.57])
	by mx.google.com with ESMTPS id fl2sm57022034wib.2.2012.04.25.02.58.02
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 25 Apr 2012 02:58:05 -0700 (PDT)
Message-ID: <4F97CAA3.6010100@gmail.com>
Date: Wed, 25 Apr 2012 11:57:55 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: using a new grub command
References: <4F97C800.5000307@jomammele.de>
In-Reply-To: <4F97C800.5000307@jomammele.de>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig77D0B36F90E5B8569E40DB8C"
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
X-List-Received-Date: Wed, 25 Apr 2012 09:58:20 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig77D0B36F90E5B8569E40DB8C
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 25.04.2012 11:46, Joachim Mammele wrote:
> checkfrontkeysresult =3D checkfrontkeys;
There is no such syntax in neither bash nor GRUB
Look at hello.c as to how make a command.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig77D0B36F90E5B8569E40DB8C
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+XyqMACgkQNak7dOguQgmsqQD/Z+Vp+HM33/g+lWNzJA23TSuK
3siB+yDGpK/lBJv1GI4A/jJpixUc193MktqVEOSznLXT6mIZLiopTkExFPln77n8
=tBIN
-----END PGP SIGNATURE-----

--------------enig77D0B36F90E5B8569E40DB8C--

