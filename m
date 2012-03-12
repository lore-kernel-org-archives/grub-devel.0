Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S710h-0007EL-Gs
	for mharc-grub-devel@gnu.org; Mon, 12 Mar 2012 04:53:43 -0400
Received: from eggs.gnu.org ([208.118.235.92]:60764)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S710e-0007Db-Bu
	for grub-devel@gnu.org; Mon, 12 Mar 2012 04:53:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S710Z-0006pQ-GG
	for grub-devel@gnu.org; Mon, 12 Mar 2012 04:53:39 -0400
Received: from mail-ee0-f41.google.com ([74.125.83.41]:53860)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S710Z-0006p9-7Z
	for grub-devel@gnu.org; Mon, 12 Mar 2012 04:53:35 -0400
Received: by eeke53 with SMTP id e53so970440eek.0
	for <grub-devel@gnu.org>; Mon, 12 Mar 2012 01:53:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=GcOHppelSe4tDxnJdTv7lUmQlXyHwA9gg3WmFpnZdfQ=;
	b=NiOs/hWfgEcifusNTT6ej3PykGYrpgZ30QR3tR+xnOC/A/aAnXGXuJWLdaUBt1aQVv
	Muur4n9RMJ/UmDrm9yVNHv0a1Jn89K1idtG6ZZwTFn2PBfBMEoZblDdqwAqWyXpOKiX7
	/Vxx/5rVT12uZyzaVdD0/zKiHPftT4MocDMmBXVgGYKSNtyz7piSeL1NlhzgFcdV3+o8
	aJR+bHIyp3BYfIbVXPeCR258Hd/lrjVlOGJ2j/bpeU2RRL5Df2vHjtniTq2e1TPYB2yj
	IHUF6cPiuzvM7oN6Owo5Hh1a2NcswRZDI1IgTFOfMqEkk+WmkvtJQCPjV3NLBOWV3y5l
	VXUQ==
Received: by 10.213.4.140 with SMTP id 12mr924601ebr.64.1331542411872;
	Mon, 12 Mar 2012 01:53:31 -0700 (PDT)
Received: from fedora.x201.phnet (public-docking-hg-9-165.ethz.ch.
	[129.132.27.165])
	by mx.google.com with ESMTPS id n56sm25739935eeb.4.2012.03.12.01.53.29
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 12 Mar 2012 01:53:30 -0700 (PDT)
Message-ID: <4F5DB988.1000802@gmail.com>
Date: Mon, 12 Mar 2012 09:53:28 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0) Gecko/20120131 Thunderbird/10.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: what is the install_device argument for grub-mknetdir
References: <4F5D6338.3020902@fifthhorseman.net>
In-Reply-To: <4F5D6338.3020902@fifthhorseman.net>
X-Enigmail-Version: 1.3.5
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig4222C97DC0B25DC5A1BBD117"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.83.41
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
X-List-Received-Date: Mon, 12 Mar 2012 08:53:41 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig4222C97DC0B25DC5A1BBD117
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12.03.2012 03:45, Daniel Kahn Gillmor wrote:
> according to the man page and grub-mknetdir --help, the usage is:
>
>   grub-mknetdir [OPTION] install_device
This was a mistake and is fixed in 2.00~beta2
>
> But it's not clear what the install_device should refer to, since
> you're really just preparing a directory -- there's no device needed,
> afaict.
>
> Can someone explain the need for this argument more clearly?  Or give
> an example of what should go there?
>
> Thanks,
>
>     --dkg
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig4222C97DC0B25DC5A1BBD117
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk9duYgACgkQNak7dOguQgk+KwEAjXXswGKfVK+cB6GFV2oYkaGX
6rXEbggH0g1ebmQ0VG0A/Rg6SDL0p0cS1MsBRA+TFwdsfGvCBFqSebQpYRCEwJca
=4Tig
-----END PGP SIGNATURE-----

--------------enig4222C97DC0B25DC5A1BBD117--

