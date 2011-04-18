Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QBvx9-0000bh-7g
	for mharc-grub-devel@gnu.org; Mon, 18 Apr 2011 17:25:51 -0400
Received: from eggs.gnu.org ([140.186.70.92]:44952)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QBvx6-0000bb-NW
	for grub-devel@gnu.org; Mon, 18 Apr 2011 17:25:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QBvx5-0000h0-N3
	for grub-devel@gnu.org; Mon, 18 Apr 2011 17:25:48 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:55241)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QBvx5-0000gu-GC
	for grub-devel@gnu.org; Mon, 18 Apr 2011 17:25:47 -0400
Received: by wyf19 with SMTP id 19so5276247wyf.0
	for <grub-devel@gnu.org>; Mon, 18 Apr 2011 14:25:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=I/5glEi/kkzk1/8WMzKfVxlnfT7bfHruNce2j0jLWTg=;
	b=wIpKOTM7Fe/2IV26KQ+v9c2h1t6CwtzYsXy0lg5ywPmelZbujyX/VXMKSXLszb09rE
	OsmlKK8ksDXALzsDIDtwBXePHEy3czeDfZr9nFml2ai9clJom1lgMuuouJMMt5xHE/wC
	WB/LduYAaoF+/JwOFnfb2BO/ysL7FlCVWFOHI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=YqaQ7ZkOeZaRGjGif1JzX2PZ49YauREzgUC4+oABgNk1vC2gkmREACqkt0A9iYizAn
	a8MosPFgkAFYYWsOvdHC0LWGAhQwg2tELMBLhNS/BeIqHCeLX7rk6NdieOFaZpOX4yAQ
	BtZTd/74uAxZONBa5+y0V+JStbd6tshtkwVsE=
Received: by 10.216.152.170 with SMTP id d42mr515637wek.39.1303161945175;
	Mon, 18 Apr 2011 14:25:45 -0700 (PDT)
Received: from debian.x201.phnet (gprs13.swisscom-mobile.ch [193.247.250.13])
	by mx.google.com with ESMTPS id x1sm3506580wbh.36.2011.04.18.14.25.43
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 18 Apr 2011 14:25:44 -0700 (PDT)
Message-ID: <4DACAC53.6020107@gmail.com>
Date: Mon, 18 Apr 2011 23:25:39 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Icon Class Bug
References: <4DAC3F8F.6000007@e7p.de>
In-Reply-To: <4DAC3F8F.6000007@e7p.de>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig034501B0A2FF117D67449F70"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 18 Apr 2011 21:25:49 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig034501B0A2FF117D67449F70
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 18.04.2011 15:41, Endres Puschner wrote:
> Hi grub-devel,
>
> as it is better to send Bugs seperate to the features, I would send
> you the bug I fixed in "Horizontal boot menu" seperately now.
>
> It is in the icon section. The first group in any menuentry was
> skipped while looking for icons before, so only icons for the second
> class would be searched.
>
committed thanks. Nest time please include changelog entry.
> Best regards,
>   Endres
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig034501B0A2FF117D67449F70
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2srFMACgkQNak7dOguQgl8kgD+LJWhb9mCtwwnjdmTi7vtRj9/
ng7mC97OyGqRU2Qb3LcA/RFmKZix39R6pDpuY0bd0PlZvmYEMFwGOLYZjY/qUDcs
=WjBo
-----END PGP SIGNATURE-----

--------------enig034501B0A2FF117D67449F70--

