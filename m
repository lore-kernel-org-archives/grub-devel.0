Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QbQMI-0003f6-Ry
	for mharc-grub-devel@gnu.org; Tue, 28 Jun 2011 00:57:10 -0400
Received: from eggs.gnu.org ([140.186.70.92]:54178)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QbQMF-0003eV-Uc
	for grub-devel@gnu.org; Tue, 28 Jun 2011 00:57:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QbQMD-0002I1-1P
	for grub-devel@gnu.org; Tue, 28 Jun 2011 00:57:07 -0400
Received: from mail-ww0-f41.google.com ([74.125.82.41]:56166)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QbQMC-0002Hl-Kb
	for grub-devel@gnu.org; Tue, 28 Jun 2011 00:57:04 -0400
Received: by wwi14 with SMTP id 14so2604008wwi.0
	for <grub-devel@gnu.org>; Mon, 27 Jun 2011 21:57:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=MO2RL57GLjLdrtvs8PfR8TddEezRxP1ajBpthnuxXDA=;
	b=WEmpsfLp9JLbxPsJ7/eIf51167/zrUawok7GjmOWt0CD7DkZmmYbp1mefVNWs67JCv
	/64IlwTRM9CFBCJTLBsf6koT9c/nh5Z4zPbN22b8p//hWLfj1a3SsSUnIGG3TAExq/Dk
	B7l5Fcp45NCVjd2cioDV0DbaB2EHa448lWCWU=
Received: by 10.216.16.79 with SMTP id g57mr3900442weg.74.1309237023180;
	Mon, 27 Jun 2011 21:57:03 -0700 (PDT)
Received: from debian.x201.phnet (68-33.203-62.cust.bluewin.ch [62.203.33.68])
	by mx.google.com with ESMTPS id
	w58sm3079073weq.25.2011.06.27.21.57.01
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 27 Jun 2011 21:57:02 -0700 (PDT)
Message-ID: <4E095F1C.3020404@gmail.com>
Date: Tue, 28 Jun 2011 06:57:00 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.17) Gecko/20110606 Iceowl/1.0b2 Icedove/3.1.10
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: bug with install with cygwin
References: <4E0932DF.6040502@gmail.com>
In-Reply-To: <4E0932DF.6040502@gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigB23833FF2D052CF2FF8BC5F3"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.41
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
X-List-Received-Date: Tue, 28 Jun 2011 04:57:09 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigB23833FF2D052CF2FF8BC5F3
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 28.06.2011 03:48, J.V. wrote:
> I have two disks in my system (neither of which are Linux).
>
> Disk 1:    Windows 7 on (Sata connection 1)
> Disk 2:    VMWare ESXi (Sata connection 2)
>
> The only way I could get grub (1.98) installed on the Windows 7 disk
> was to install cygwin and use the grub utilities there.
>
Please don't submit same message to 2 MLs
> I did a grub-install and then grub-mkconfig -o /boot/grub/grub.cfg
>
> After rebooting, I was taken to the grub> prompt
>
> I should have been given a graphical selection of the two OS's on the
> two disks that I have.
>
> =3D> It was not possible to install grub using CentOS 5.6 live CD or
> CentOS 5.6 Installation CD so had to use cygwin.
>
> If this bug is fixed, please let me know or provide a tracking number
> as I would like to use grub.  Until then am using a hacked version of
> System Commander (commercial).
>
> J.V.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigB23833FF2D052CF2FF8BC5F3
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4JXxwACgkQNak7dOguQgm3pwD+JXMJUvR5FNQuemJ1SUKTUJqj
odGjRBmbmwtEM0nxSBAA/0p/aTutHL8KPJVy/EtztuQNHgV1P4TM89egpr+oBaAn
=gIJe
-----END PGP SIGNATURE-----

--------------enigB23833FF2D052CF2FF8BC5F3--

