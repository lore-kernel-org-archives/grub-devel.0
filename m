Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q5jMl-0004lU-KY
	for mharc-grub-devel@gnu.org; Fri, 01 Apr 2011 14:46:39 -0400
Received: from [140.186.70.92] (port=58644 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q5jMf-0004iO-V8
	for grub-devel@gnu.org; Fri, 01 Apr 2011 14:46:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q5jMd-000220-NU
	for grub-devel@gnu.org; Fri, 01 Apr 2011 14:46:32 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:37448)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q5jMd-00021c-FE
	for grub-devel@gnu.org; Fri, 01 Apr 2011 14:46:31 -0400
Received: by wwb39 with SMTP id 39so3828622wwb.30
	for <grub-devel@gnu.org>; Fri, 01 Apr 2011 11:46:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=cKE4t21nuToGktg34mTSUVjJ8htQObRYmNlwbG5DKdc=;
	b=wghRTU7UVi3TMIGX6bAatThTt3p1JMHzFcVfuba0vxKhDmeJJ8OltggA8gG1BYq2cd
	X0SF7+J31BuhDUZhQAl/VeCSLfTqu1PkRCJQCmMVawopuDikx3/6d30rcQe0pMYHLehp
	LJhhclwFMiy3+9aJ2GN9l53hrQwTuvCQy8QoA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=IFTMxxitZBFoX1cRPVtXaNmGF3jkK4xyuZl51GpK28w84pPK358i2MKMJxPyKhrVHJ
	Q4LUVCLExDFqNJnDLtmvQ8tw1wqE3KRRGIhQ5GoO7413umsWlyvURbi872pvJMUynDVl
	/NtfQLnqAh4AF0IuuBKOrY6P3A1GXJbA+loAA=
Received: by 10.227.131.208 with SMTP id y16mr4462105wbs.43.1301683590271;
	Fri, 01 Apr 2011 11:46:30 -0700 (PDT)
Received: from debian.x201.phnet (gprs19.swisscom-mobile.ch [193.247.250.19])
	by mx.google.com with ESMTPS id
	b20sm1432618wbb.16.2011.04.01.11.46.26
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 01 Apr 2011 11:46:27 -0700 (PDT)
Message-ID: <4D961D7A.5000105@gmail.com>
Date: Fri, 01 Apr 2011 20:46:18 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20110303 Iceowl/1.0b1 Icedove/3.0.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <1279641407-17848-1-git-send-email-jimmy.jazz@gmx.net>	<20100720160831.GQ21862@riva.ucam.org>
	<4C45ED0C.4010105@gmx.net>
In-Reply-To: <4C45ED0C.4010105@gmx.net>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig60C9C50478C199972038E783"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
Cc: Jimmy.Jazz@gmx.net
Subject: Re: [PATCH] grub-1.98: support for partitionable array v1.2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 01 Apr 2011 18:46:35 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig60C9C50478C199972038E783
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 20.07.2010 20:38, Jimmy.Jazz@gmx.net wrote:
> That is the main difference and here the patches i *propose* come in ha=
ndy.
> You don't have to repartition or reinstall grub on the failed disk. Jus=
t
> add the spare and let's go.
>  =20
You can't just tell: "Let's try install to XYZ". It needs to be first
made sure that it's safe.
> Also they [patches] need to be reviewed.
I've looked into them and it seems that they don't offer anything
compared to Colin's and they contain too much pure debug changes. If you
disagree please clean up the parts which you consider of use and rebased
on trunk

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig60C9C50478C199972038E783
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2WHXoACgkQNak7dOguQglJTgEAlJcbjEOXMFo9sJ/hjjvJy5g2
AokQf08SLB50fa1caBcA/jVKAbfHzwaBY77H3hdMarJi5W2LtoffXzX/KOMfrM5z
=9Sgh
-----END PGP SIGNATURE-----

--------------enig60C9C50478C199972038E783--

