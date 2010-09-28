Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P0gjZ-0007fg-Fy
	for mharc-grub-devel@gnu.org; Tue, 28 Sep 2010 16:25:05 -0400
Received: from [140.186.70.92] (port=57374 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P0gjU-0007cW-D9
	for grub-devel@gnu.org; Tue, 28 Sep 2010 16:25:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1P0gjT-0004WP-8v
	for grub-devel@gnu.org; Tue, 28 Sep 2010 16:25:00 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:34233)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1P0gjT-0004WH-2w
	for grub-devel@gnu.org; Tue, 28 Sep 2010 16:24:59 -0400
Received: by bwz10 with SMTP id 10so98043bwz.0
	for <grub-devel@gnu.org>; Tue, 28 Sep 2010 13:24:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=6YfGV7PUWFtBCRb3363zSxQQq8ePM6717U+v4FbunwU=;
	b=dpHp+nn/buR0BiAI5Gga5jwE7PHmkURWruUQOumRQoIakEaTklz9h652EIookHq8cR
	rvyUjz++gDG8d6oOrNl6bPVJMmI6jA8U29w27drGC074Bo7t4M8j3fb2AQuRR14vMgkp
	/Ob9aFP+NPPlGPxGYRVtoYh9HVk5GY9dEPaME=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=UXCRA/L/aur6zt2z7ksGwMYgTIGjfzZefXTNlt3xC0qMNv3AflrmXdw8aFzGZ45HEP
	gxI2tWZ/1uNdn2xPH0eZSmYNCi9aKlk95GaS2C+uT+UdcOs07yqutiO4EO296NdLres9
	ddLUIquTHWJxrTp7n1akmCGW02O4VC+gbtc0M=
Received: by 10.204.47.214 with SMTP id o22mr522748bkf.17.1285705497913;
	Tue, 28 Sep 2010 13:24:57 -0700 (PDT)
Received: from debian.bg45.phnet (gprs49.swisscom-mobile.ch [193.247.250.49])
	by mx.google.com with ESMTPS id x13sm5978122bki.0.2010.09.28.13.24.53
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 28 Sep 2010 13:24:55 -0700 (PDT)
Message-ID: <4CA24F0B.904@gmail.com>
Date: Tue, 28 Sep 2010 22:24:43 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4CA0FF76.90207@mur.at>
In-Reply-To: <4CA0FF76.90207@mur.at>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig98F369898A6C46B92B0E9DEB"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] segfault in grub-probe when spare or faulty disks are
 found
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
X-List-Received-Date: Tue, 28 Sep 2010 20:25:01 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig98F369898A6C46B92B0E9DEB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 09/27/2010 10:32 PM, Martin Schitter wrote:
> the actual raid implementation doesn't handle spare or faulty drives
> in a linux software raid array in a sane way. grub-probe will
> reproducible crash in such a setup.
>
> please include the attached trivial patch to fix this problem.
>
I didn't respond to the patch because it's not correct: it only
propagates the restriction instead of removing it. Thanks for reporting
the issue. I'll fix it tomorrow (hopefully)
> for more information see:
>
> https://savannah.gnu.org/bugs/?31119
> http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D593652
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig98F369898A6C46B92B0E9DEB
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkyiTwwACgkQNak7dOguQgmMeQD9Hq5oJiA5PPjM/iSPIDRFlxVD
i3wsUkcHWKW/Ri1CipoBAJDXKo4cwpjcyy0d6u4oG8gtPCcTPpo3E1Z2nYwVCvKf
=h6Bu
-----END PGP SIGNATURE-----

--------------enig98F369898A6C46B92B0E9DEB--

