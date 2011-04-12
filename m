Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Q9Xke-0000sO-6B
	for mharc-grub-devel@gnu.org; Tue, 12 Apr 2011 03:11:04 -0400
Received: from eggs.gnu.org ([140.186.70.92]:44481)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q9Xkb-0000rZ-2p
	for grub-devel@gnu.org; Tue, 12 Apr 2011 03:11:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q9Xka-0007I6-9T
	for grub-devel@gnu.org; Tue, 12 Apr 2011 03:11:01 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:36928)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q9Xka-0007Ho-2y
	for grub-devel@gnu.org; Tue, 12 Apr 2011 03:11:00 -0400
Received: by wwb39 with SMTP id 39so6514868wwb.30
	for <grub-devel@gnu.org>; Tue, 12 Apr 2011 00:10:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=ZhdfWTV9CM9vYoKYoDSfKgxTtESvFYOmPRwKZIP9pB4=;
	b=nlqkTLhaBSxDeCtSriPnPRhGakHm2Wxo6y681+5xvodQVBwbJtUSKYasGzi3For3+P
	Kru95OsVI1ZQPNb8fZTyZTpCHbPZV6vLpXcIU/+6oD8/HO0mumITK4atQsXkX8eVuoXX
	7nDxScegJMZyQbv8GgtDcLBH6kxWyxSaTrilg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=ETYJFfktHsavkNv/TtecEakNIrAHcHOmQin5c9cztP423DAmjC8IW9QaMYthuP0TN4
	CHznOEKfu2Ua2p+VNCVFAykBUYG2oFTPFEjFMoZna7qhvcfT49hn2T8GF8fDXE1b5cA7
	09KQTyQkqqFKG15XwfFq8cpPsjjW+t6jYyGWM=
Received: by 10.227.16.98 with SMTP id n34mr2965627wba.31.1302592259473;
	Tue, 12 Apr 2011 00:10:59 -0700 (PDT)
Received: from debian.x201.phnet (public-docking-hg-4-192.ethz.ch
	[129.132.244.192])
	by mx.google.com with ESMTPS id e13sm3832651wbi.6.2011.04.12.00.10.58
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 12 Apr 2011 00:10:58 -0700 (PDT)
Message-ID: <4DA3FB00.7040706@gmail.com>
Date: Tue, 12 Apr 2011 09:10:56 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Issues with grub.cfg
References: <BANLkTikRZbvY6BNWGj=gT=qPQUP9ywu+dw@mail.gmail.com>
In-Reply-To: <BANLkTikRZbvY6BNWGj=gT=qPQUP9ywu+dw@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig545DCCFF4C1F5B63ABC90246"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Tue, 12 Apr 2011 07:11:02 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig545DCCFF4C1F5B63ABC90246
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12.04.2011 08:48, Harshit Jain wrote:
> 2) I used 'grub-mkconfig' to create grub.cfg. In menuentry "GNU/Linux,
> with Linux 2.6.35-22-generic (on /dev/sdb1)'', there is bug in line
> using 'linux' command (line no. 122) where the
> UUID=3D9170712c-b76f-4363-b993-76c90d50b997 (installed on internal HD)
> is used instead of UUID=3D67af37cd-7a2d-4472-99f9-4ecdd8f0e591
> (installed on external HD).  Imho, there is some in grub-mkconfig scrip=
t.
What's the output of linux-boot-prober /dev/sdb1 ?

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig545DCCFF4C1F5B63ABC90246
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2j+wAACgkQNak7dOguQgmoUgD7B6+tHKjneQtmS7Qr7IeKgVEN
iKEGaaRnTasl+UnVFoAA/1ZswOrXSkVMaBp1MwHqg+YvPuCiZA3K6W6VeNOPHKrF
=UqnK
-----END PGP SIGNATURE-----

--------------enig545DCCFF4C1F5B63ABC90246--

