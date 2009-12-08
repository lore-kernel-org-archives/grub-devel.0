Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHnk6-0007Ed-UM
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2009 19:15:51 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHnk3-0007AO-Hv
	for grub-devel@gnu.org; Mon, 07 Dec 2009 19:15:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHnjx-000740-FO
	for grub-devel@gnu.org; Mon, 07 Dec 2009 19:15:45 -0500
Received: from [199.232.76.173] (port=38939 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHnjx-00073r-9d
	for grub-devel@gnu.org; Mon, 07 Dec 2009 19:15:41 -0500
Received: from ey-out-1920.google.com ([74.125.78.149]:65036)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NHnjx-0008JT-BV
	for grub-devel@gnu.org; Mon, 07 Dec 2009 19:15:41 -0500
Received: by ey-out-1920.google.com with SMTP id 4so537023eyg.34
	for <grub-devel@gnu.org>; Mon, 07 Dec 2009 16:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=8Oy8eEefm6OmZz02j7Rsf8tXeSF2shJ6mEGcfqF7zmA=;
	b=aQcDl3vLNfL2rqHpAnQ4vSowwlQ3F0hEZQk3NA5Oqx/uXLsYsMMMktgth8MIGeN3ke
	4+/nrjb2/iRiYmKeG8hZdI8dT/HYK7T+jPkxM8K4LHux8fK+siFA3wy/WXXt8MhdLIhg
	qcw8XPo8+d+4lC7zAw3rXCQmyHxNZX+/Vu/gQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=EQKZcAz/8y4l552UeZEr06Sj3F7NqidSHqgZ50ugvONBnxawV7Ht+UCFpvKrTgaDwT
	Qaf8U5njr4AkOueU0L4d1emKoisZeG43uyhb9gWqRh/XMGmKJuVoYM509amXOJty2dgW
	+fY71mJMODJJbFWW0dlIYEMZVjsh6NiQ4i7lA=
Received: by 10.213.98.140 with SMTP id q12mr311634ebn.1.1260231339976;
	Mon, 07 Dec 2009 16:15:39 -0800 (PST)
Received: from debian.bg45.phnet (gprs01.swisscom-mobile.ch [193.247.250.1])
	by mx.google.com with ESMTPS id 16sm92246ewy.6.2009.12.07.16.15.38
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 07 Dec 2009 16:15:39 -0800 (PST)
Message-ID: <4B1D9AA2.6060505@gmail.com>
Date: Tue, 08 Dec 2009 01:15:30 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20091207140923.GA6439@riva.ucam.org>
	<4B1D7C04.1000503@gmail.com>	<20091207231203.GK6439@riva.ucam.org>	<20091207233836.GA10791@riva.ucam.org>
	<4B1D96E0.1020004@gmail.com> <20091208001033.GQ6439@riva.ucam.org>
In-Reply-To: <20091208001033.GQ6439@riva.ucam.org>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig3DFD659047D510B6CADCC7A0"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Build failures on Ubuntu due to gettext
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
X-List-Received-Date: Tue, 08 Dec 2009 00:15:48 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig3DFD659047D510B6CADCC7A0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Colin Watson wrote:
> What on earth?! I said nothing of the kind! That would obviously be
> completely insane.
Sorry for having misunderstood you.
>  How did you arrive at that impression?
>  =20
Extrapolation of proposed changes since a lot of patches in gettext
threads were "samples".
> My patch made the following transformation:
>
> -  grub_printf (_("literal string"));
> +  grub_printf ("%s", _("literal string"));
>
> This was only necessary in five places, so I doubt that a function is
> worth it.
>  =20
Then it's not worth it. But again we haven't gettext'ized whole grub2
yet to know for sure. Perhaps a macro so we can change it later if
necessary?
> Thanks,
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig3DFD659047D510B6CADCC7A0
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAksdmqgACgkQNak7dOguQgnJPgEAp03wzpM3k8L1HheP87tUqNKE
qoiZbLM6IqP5DM2tOTUA/R/sSIjQoxB5d3q5wcS8MnkEbKbw+bMP7cvj/kolYF9W
=3a8x
-----END PGP SIGNATURE-----

--------------enig3DFD659047D510B6CADCC7A0--


